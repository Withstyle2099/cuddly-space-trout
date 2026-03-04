# Dockerfile for LSI Predictive AI Model Streamlit app
# Builds a lightweight image that can be deployed anywhere a container
# runtime is available (ECS, GCP Cloud Run, Azure Container Instances, etc.)

FROM python:3.11-slim

# set working directory
WORKDIR /app

# install dependencies
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# copy application code and data
COPY . .

# expose Streamlit port
EXPOSE 8501

# launch the app
CMD ["streamlit", "run", "lsi_streamlit_app.py", "--server.port=8501", "--server.address=0.0.0.0"]