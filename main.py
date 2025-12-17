import streamlit as st
import pandas as pd
from datetime import datetime

# Import fungsi dari config.py (view_movies, view_genres, ...)
from config import *

# Set konfigurasi halaman dashboard
st.set_page_config("Movie Dashboard", page_icon="", layout="wide")

# Ambil data film
result_movies = view_movies()

# Buat DataFrame film
df_movies = pd.DataFrame(result_movies, columns=[
    "id_film", "judul", "rating", "deskripsi", "user_rating", "durasi_film", "votes", "tahun", "genres", "sutradara", "aktor"
])

# Pastikan tipe kolom yang sesuai
if not df_movies.empty:
    df_movies['rating'] = pd.to_numeric(df_movies['rating'], errors='coerce')
    df_movies['user_rating'] = pd.to_numeric(df_movies['user_rating'], errors='coerce')
    df_movies['tahun'] = pd.to_numeric(df_movies['tahun'], errors='coerce').astype('Int64')
    df_movies['durasi_film'] = pd.to_numeric(df_movies['durasi_film'], errors='coerce').astype('Int64')


def calculate_age(birthdate):
    """Return age in years given a birthdate (date, datetime, or string). Returns None if invalid."""
    if birthdate is None:
        return None
    try:
        # Use pandas to parse many formats and handle datelike objects
        b = pd.to_datetime(birthdate, errors='coerce')
        if pd.isna(b):
            return None
        today = pd.Timestamp.now()
        age = today.year - b.year - ((today.month, today.day) < (b.month, b.day))
        return int(age)
    except Exception:
        return None


def get_aktor_df():
    """Load aktor data via view_aktor() and compute tanggal_lahir and usia."""
    result_aktor = view_aktor()
    if not result_aktor:
        return pd.DataFrame(columns=["id_aktor", "nama_aktor", "jenis_kelamin", "tanggal_lahir", "tanggal_lahir_display", "usia", "email"])
    df = pd.DataFrame(result_aktor, columns=["id_aktor", "nama_aktor", "jenis_kelamin", "tanggal_lahir", "email"])
    df['tanggal_lahir'] = pd.to_datetime(df['tanggal_lahir'], errors='coerce')
    df['tanggal_lahir_display'] = df['tanggal_lahir'].dt.date.astype('object')
    df['usia'] = df['tanggal_lahir'].apply(lambda x: calculate_age(x))
    return df


def visualizations_dashboard():
    """Show several charts to help audience understand the dataset."""
    st.markdown("## 📊 Visualisasi Data")

    # Basic metrics
    total_movies = df_movies.shape[0]
    aktor_df = get_aktor_df()
    total_aktor = aktor_df.shape[0]

    col1, col2 = st.columns(2)
    with col1:
        st.metric(label="🎬 Total Film", value=total_movies)
    with col2:
        st.metric(label="🎭 Total Aktor", value=total_aktor)

    # Films per year
    if 'tahun' in df_movies.columns and not df_movies['tahun'].dropna().empty:
        films_per_year = df_movies.groupby('tahun').size().sort_index()
        st.markdown("### Film per Tahun")
        st.bar_chart(films_per_year)

    # Top genres
    if 'genres' in df_movies.columns and df_movies['genres'].notna().any():
        genres_series = df_movies['genres'].dropna().str.split(', ').explode()
        top_genres = genres_series.value_counts().nlargest(10)
        st.markdown("### Top Genre (10 Teratas)")
        st.bar_chart(top_genres)

    # Rating distribution
    if 'rating' in df_movies.columns and df_movies['rating'].notna().any():
        # In the dataset `rating` encodes audience age classification (e.g. 0, 13, 17).
        # Show a categorical distribution by those codes with friendly labels.
        st.markdown("### Jumlah Produksi Film Menurut Rating Usia Penonton")
        ratings = df_movies['rating'].dropna()
        # If ratings look like small set of integer codes, treat as categories
        try:
            rating_codes = ratings.astype(int)
            rating_counts = rating_codes.value_counts().sort_index()
            label_map = {0: 'Semua Umur', 13: '13+', 17: '17+'}
            rating_counts.index = rating_counts.index.map(lambda x: label_map.get(x, str(x)))
            st.bar_chart(rating_counts)
        except Exception:
            # Fallback to numeric bins if values are not integer-like
            bins = pd.cut(ratings, bins=10)
            rating_counts = bins.value_counts().sort_index()
            rating_counts.index = rating_counts.index.astype(str)
            st.bar_chart(rating_counts)

        # Also show distribution of `user_rating` (numeric viewer scores) if available
        if 'user_rating' in df_movies.columns and df_movies['user_rating'].notna().any():
            st.markdown("###  User Rating Film (Skor Pengguna)")
            ur = df_movies['user_rating'].dropna()
            ur_bins = pd.cut(ur, bins=10)
            ur_counts = ur_bins.value_counts().sort_index()
            ur_counts.index = ur_counts.index.astype(str)
            st.bar_chart(ur_counts)

    # Top aktor berdasarkan jumlah film (menggunakan kolom 'aktor' di df_movies)
    if 'aktor' in df_movies.columns and df_movies['aktor'].notna().any():
        actors_series = df_movies['aktor'].dropna().str.split(', ').explode()
        top_actors = actors_series.value_counts().nlargest(10)
        st.markdown("### Aktor dengan Penampilan Terbanyak (10 Teratas)")
        st.bar_chart(top_actors)

    # Distribusi usia aktor
    if 'usia' in aktor_df.columns and aktor_df['usia'].notna().any():
        st.markdown("### Distribusi Usia Aktor")
        ages = aktor_df['usia'].dropna()
        age_bins = pd.cut(ages, bins=[0,18,25,35,45,55,65,100])
        age_counts = age_bins.value_counts().sort_index()
        # Convert Interval index to strings for serialization
        age_counts.index = age_counts.index.astype(str)
        st.bar_chart(age_counts)



def tabelMovies_dan_export():
    if df_movies.empty:
        st.warning("Tidak ada data film untuk ditampilkan.")
        return

    # Hitung jumlah film
    total_movies = df_movies.shape[0]

    # Tampilkan metrik
    col1, col2, col3 = st.columns(3)
    with col1:
        st.metric(label="🎬 Total Film", value=total_movies, delta="Semua Data")

    # Sidebar: Filter Tahun, Rating, dan Genre
    st.sidebar.header("Filter Film")

    # Determine year range and create slider safely (handle min==max)
    min_year = int(df_movies['tahun'].min()) if df_movies['tahun'].notna().any() else 1900
    max_year = int(df_movies['tahun'].max()) if df_movies['tahun'].notna().any() else datetime.now().year
    if min_year >= max_year:
        # Streamlit's slider still errors when min==max in some versions; use a number_input as fallback
        yr = st.sidebar.number_input("Pilih Tahun", min_value=int(min_year), max_value=int(max_year), value=int(min_year), step=1)
        year_range = (int(yr), int(yr))
    else:
        year_range = st.sidebar.slider(
            "Pilih Rentang Tahun",
            min_value=int(min_year),
            max_value=int(max_year),
            value=(int(min_year), int(max_year))
        )

    # Determine rating range and create slider safely (handle min==max)
    min_rating = float(df_movies['rating'].min()) if df_movies['rating'].notna().any() else 0.0
    max_rating = float(df_movies['rating'].max()) if df_movies['rating'].notna().any() else 10.0
    if min_rating >= max_rating:
        # Use number_input for rating when min==max to avoid slider error
        rt = st.sidebar.number_input("Pilih Rating", min_value=float(min_rating), max_value=float(max_rating), value=float(min_rating), step=0.1, format="%.1f")
        rating_range = (float(rt), float(rt))
    else:
        rating_range = st.sidebar.slider(
            "Pilih Rentang Rating",
            min_value=float(min_rating),
            max_value=float(max_rating),
            value=(float(min_rating), float(max_rating))
        )

    # Genre list from DB
    genres_list = [g[1] for g in view_genres()] if callable(view_genres) else []
    selected_genres = st.sidebar.multiselect("Pilih Genre (kosong = semua)", options=genres_list)

    # Terapkan filter
    filtered_df = df_movies[
        df_movies['tahun'].between(year_range[0], year_range[1]) &
        df_movies['rating'].between(rating_range[0], rating_range[1])
    ]

    if selected_genres:
        # cek apakah salah satu genre terpilih ada di kolom genres
        pattern = '|'.join([fr"\b{g}\b" for g in selected_genres])
        filtered_df = filtered_df[filtered_df['genres'].str.contains(pattern, na=False)]

    # Tampilkan tabel film
    st.markdown("### 📋 Tabel Data Film")
    showdata = st.multiselect(
        "Pilih Kolom Film yang Ditampilkan",
        options=filtered_df.columns,
        default=["id_film", "judul", "rating", "tahun", "durasi_film", "genres", "sutradara"]
    )

    st.dataframe(filtered_df[showdata], use_container_width=True)

    # Fungsi helper untuk konversi CSV
    @st.cache_data
    def convert_df_to_csv(_df):
        return _df.to_csv(index=False).encode('utf-8')

    csv = convert_df_to_csv(filtered_df[showdata])
    st.download_button(
        label="⬇️ Download Data Film sebagai CSV",
        data=csv,
        file_name='data_film.csv',
        mime='text/csv'
    )

    # Detail film: pilih film untuk melihat info lengkap
    st.markdown("### 🔎 Detail Film")
    selected_title = st.selectbox("Pilih Film untuk Detail", options=sorted(df_movies['judul'].tolist()))
    if selected_title:
        movie_row = df_movies[df_movies['judul'] == selected_title].iloc[0]
        st.subheader(movie_row['judul'])
        st.markdown(f"**Tahun:** {movie_row['tahun'] if pd.notna(movie_row['tahun']) else '-'}")
        st.markdown(f"**Rating:** {movie_row['rating'] if pd.notna(movie_row['rating']) else '-'}")
        st.markdown(f"**User Rating:** {movie_row['user_rating'] if pd.notna(movie_row['user_rating']) else '-'}")
        st.markdown(f"**Durasi:** {movie_row['durasi_film']} menit" if pd.notna(movie_row['durasi_film']) else "**Durasi:** -")
        st.markdown(f"**Votes:** {movie_row['votes'] if pd.notna(movie_row['votes']) else '-'}")
        st.markdown(f"**Genre(s):** {movie_row['genres'] if pd.notna(movie_row['genres']) else '-'}")
        st.markdown(f"**Sutradara:** {movie_row['sutradara'] if pd.notna(movie_row['sutradara']) else '-'}")
        st.markdown(f"**Aktor:** {movie_row['aktor'] if pd.notna(movie_row['aktor']) else '-'}")
        st.markdown("---")
        st.markdown(f"**Deskripsi:**\n\n{movie_row['deskripsi'] if pd.notna(movie_row['deskripsi']) else 'Tidak ada deskripsi.'}")


def tabelAktor_dan_export():
    result_aktor = view_aktor()
    if not result_aktor:
        st.warning("Tidak ada data aktor untuk ditampilkan.")
        return
    
    df_aktor = pd.DataFrame(result_aktor, columns=["id_aktor", "nama_aktor", "jenis_kelamin", "tanggal_lahir", "email"])

    # Normalize tanggal_lahir and compute usia
    # Keep tanggal_lahir as ISO string for display if present
    df_aktor['tanggal_lahir'] = pd.to_datetime(df_aktor['tanggal_lahir'], errors='coerce')
    df_aktor['tanggal_lahir_display'] = df_aktor['tanggal_lahir'].dt.date.astype('object')
    df_aktor['usia'] = df_aktor['tanggal_lahir'].apply(lambda x: calculate_age(x))
    
    total_aktor = df_aktor.shape[0]
    
    col1, col2, col3 = st.columns(3)
    with col1:
        st.metric(label="🎭 Total Aktor", value=total_aktor, delta="Semua Data")
    
    st.markdown("### 📋 Tabel Data Aktor")
    # Provide friendly column choices (use display column for tanggal_lahir)
    col_options = ['id_aktor', 'nama_aktor', 'jenis_kelamin', 'tanggal_lahir_display', 'usia', 'email']
    showdata = st.multiselect(
        "Pilih Kolom Aktor yang Ditampilkan",
        options=col_options,
        default=["id_aktor", "nama_aktor", "jenis_kelamin", "usia"]
    )

    # Prepare frame for display/download
    display_df = pd.DataFrame()
    if 'id_aktor' in showdata:
        display_df['id_aktor'] = df_aktor['id_aktor']
    if 'nama_aktor' in showdata:
        display_df['nama_aktor'] = df_aktor['nama_aktor']
    if 'jenis_kelamin' in showdata and 'jenis_kelamin' in df_aktor.columns:
        display_df['jenis_kelamin'] = df_aktor['jenis_kelamin']
    if 'tanggal_lahir_display' in showdata:
        display_df['tanggal_lahir'] = df_aktor['tanggal_lahir_display']
    if 'usia' in showdata:
        display_df['usia'] = df_aktor['usia']
    if 'email' in showdata and 'email' in df_aktor.columns:
        display_df['email'] = df_aktor['email']

    st.dataframe(display_df, use_container_width=True)
    
    @st.cache_data
    def convert_df_to_csv(_df):
        return _df.to_csv(index=False).encode('utf-8')
    
    # For CSV, expose tanggal_lahir as ISO strings and usia
    csv_df = pd.DataFrame()
    if 'id_aktor' in showdata:
        csv_df['id_aktor'] = df_aktor['id_aktor']
    if 'nama_aktor' in showdata:
        csv_df['nama_aktor'] = df_aktor['nama_aktor']
    if 'jenis_kelamin' in showdata and 'jenis_kelamin' in df_aktor.columns:
        csv_df['jenis_kelamin'] = df_aktor['jenis_kelamin']
    if 'tanggal_lahir_display' in showdata:
        csv_df['tanggal_lahir'] = df_aktor['tanggal_lahir_display']
    if 'usia' in showdata:
        csv_df['usia'] = df_aktor['usia']
    if 'email' in showdata and 'email' in df_aktor.columns:
        csv_df['email'] = df_aktor['email']

    csv = convert_df_to_csv(csv_df)
    st.download_button(
        label="⬇️ Download Data Aktor sebagai CSV",
        data=csv,
        file_name='data_aktor.csv',
        mime='text/csv'
    )


def tabelSutradara_dan_export():
    result_sutradara = view_sutradara()
    if not result_sutradara:
        st.warning("Tidak ada data sutradara untuk ditampilkan.")
        return
    
    df_sutradara = pd.DataFrame(result_sutradara, columns=["id_sutradara", "nama_sutradara", "jenis_kelamin", "tanggal_lahir", "email"])
    # normalize tanggal_lahir and compute usia
    df_sutradara['tanggal_lahir'] = pd.to_datetime(df_sutradara['tanggal_lahir'], errors='coerce')
    df_sutradara['tanggal_lahir_display'] = df_sutradara['tanggal_lahir'].dt.date.astype('object')
    df_sutradara['usia'] = df_sutradara['tanggal_lahir'].apply(lambda x: calculate_age(x))

    total_sutradara = df_sutradara.shape[0]
    
    col1, col2, col3 = st.columns(3)
    with col1:
        st.metric(label="🎬 Total Sutradara", value=total_sutradara, delta="Semua Data")
    
    st.markdown("### 📋 Tabel Data Sutradara")
    col_options = ['id_sutradara', 'nama_sutradara', 'jenis_kelamin', 'tanggal_lahir_display', 'usia', 'email']
    showdata = st.multiselect(
        "Pilih Kolom Sutradara yang Ditampilkan",
        options=col_options,
        default=["id_sutradara", "nama_sutradara", "jenis_kelamin"]
    )

    display_df = pd.DataFrame()
    if 'id_sutradara' in showdata:
        display_df['id_sutradara'] = df_sutradara['id_sutradara']
    if 'nama_sutradara' in showdata:
        display_df['nama_sutradara'] = df_sutradara['nama_sutradara']
    if 'jenis_kelamin' in showdata and 'jenis_kelamin' in df_sutradara.columns:
        display_df['jenis_kelamin'] = df_sutradara['jenis_kelamin']
    if 'tanggal_lahir_display' in showdata:
        display_df['tanggal_lahir'] = df_sutradara['tanggal_lahir_display']
    if 'usia' in showdata:
        display_df['usia'] = df_sutradara['usia']
    if 'email' in showdata and 'email' in df_sutradara.columns:
        display_df['email'] = df_sutradara['email']

    st.dataframe(display_df, use_container_width=True)

    @st.cache_data
    def convert_df_to_csv(_df):
        return _df.to_csv(index=False).encode('utf-8')

    csv_df = pd.DataFrame()
    if 'id_sutradara' in showdata:
        csv_df['id_sutradara'] = df_sutradara['id_sutradara']
    if 'nama_sutradara' in showdata:
        csv_df['nama_sutradara'] = df_sutradara['nama_sutradara']
    if 'jenis_kelamin' in showdata and 'jenis_kelamin' in df_sutradara.columns:
        csv_df['jenis_kelamin'] = df_sutradara['jenis_kelamin']
    if 'tanggal_lahir_display' in showdata:
        csv_df['tanggal_lahir'] = df_sutradara['tanggal_lahir_display']
    if 'usia' in showdata:
        csv_df['usia'] = df_sutradara['usia']
    if 'email' in showdata and 'email' in df_sutradara.columns:
        csv_df['email'] = df_sutradara['email']

    csv = convert_df_to_csv(csv_df)
    st.download_button(
        label="⬇️ Download Data Sutradara sebagai CSV",
        data=csv,
        file_name='data_sutradara.csv',
        mime='text/csv'
    )


def tabelGenre_dan_export():
    result_genre = view_genres()
    if not result_genre:
        st.warning("Tidak ada data genre untuk ditampilkan.")
        return
    
    df_genre = pd.DataFrame(result_genre, columns=["id_genre", "nama_genre"])
    
    total_genre = df_genre.shape[0]
    
    col1, col2, col3 = st.columns(3)
    with col1:
        st.metric(label="🎭 Total Genre", value=total_genre, delta="Semua Data")
    
    st.markdown("### 📋 Tabel Data Genre")
    showdata = st.multiselect(
        "Pilih Kolom Genre yang Ditampilkan",
        options=df_genre.columns,
        default=["id_genre", "nama_genre"]
    )
    
    st.dataframe(df_genre[showdata], use_container_width=True)
    
    @st.cache_data
    def convert_df_to_csv(_df):
        return _df.to_csv(index=False).encode('utf-8')
    
    csv = convert_df_to_csv(df_genre[showdata])
    st.download_button(
        label="⬇️ Download Data Genre sebagai CSV",
        data=csv,
        file_name='data_genre.csv',
        mime='text/csv'
    )


def tabelKarakter_dan_export():
    result_karakter = view_karakter()
    if not result_karakter:
        st.warning("Tidak ada data karakter untuk ditampilkan.")
        return
    
    df_karakter = pd.DataFrame(result_karakter, columns=[
        "id_film", "id_aktor", "nama_karakter", "judul_film", "nama_aktor"
    ])
    
    total_karakter = df_karakter.shape[0]
    
    col1, col2, col3 = st.columns(3)
    with col1:
        st.metric(label="👤 Total Karakter", value=total_karakter, delta="Semua Data")
    
    st.markdown("### 📋 Tabel Data Karakter")
    showdata = st.multiselect(
        "Pilih Kolom Karakter yang Ditampilkan",
        options=df_karakter.columns,
        default=["nama_karakter", "judul_film", "nama_aktor"]
    )
    
    st.dataframe(df_karakter[showdata], use_container_width=True)
    
    @st.cache_data
    def convert_df_to_csv(_df):
        return _df.to_csv(index=False).encode('utf-8')
    
    csv = convert_df_to_csv(df_karakter[showdata])
    st.download_button(
        label="⬇️ Download Data Karakter sebagai CSV",
        data=csv,
        file_name='data_karakter.csv',
        mime='text/csv'
    )


# Sidebar untuk memilih tampilan
st.sidebar.success("Pilih Tabel:")
if st.sidebar.checkbox("Tampilkan Film"):
    tabelMovies_dan_export()
if st.sidebar.checkbox("Tampilkan Aktor"):
    tabelAktor_dan_export()
if st.sidebar.checkbox("Tampilkan Sutradara"):
    tabelSutradara_dan_export()
if st.sidebar.checkbox("Tampilkan Genre"):
    tabelGenre_dan_export()
if st.sidebar.checkbox("Tampilkan Karakter"):
    tabelKarakter_dan_export()
# Visualisasi data
if st.sidebar.checkbox("Tampilkan Visualisasi"):
    visualizations_dashboard()