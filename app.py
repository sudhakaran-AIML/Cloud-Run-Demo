# app.py
import streamlit as st

# Set page config with a colorful theme
st.set_page_config(
    page_title="GCP Cloud Run Demo",
    page_icon=":cloud:",
    layout="centered",
    initial_sidebar_state="collapsed",
)

# Custom CSS for vibrant background
st.markdown(
    """
    <style>
    .stApp {
        background: linear-gradient(135deg, #ff9a9e 0%, #fad0c4 100%);
        color: #333333;
    }
    </style>
    """,
    unsafe_allow_html=True,
)

st.title("Welcome to the demo of GCP Cloud Run offering")
st.write(
    "This simple Streamlit app showcases a colorful template and can be deployed to Google Cloud Run using Docker."
)

# Add a simple interactive element
if st.button("Say Hello"):
    st.success("Hello from Cloud Run!")
