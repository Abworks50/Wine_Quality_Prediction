FROM python:3.12.7

# Setting working directory
WORKDIR /app

# Copy the necessary files
COPY app.py .
COPY predict.py .
COPY requirements.txt .
COPY models ./models

# Installing dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Exposing Streamlit’s default port
EXPOSE 8501

# Run Streamlit app
CMD ["streamlit", "run", "app.py"]
