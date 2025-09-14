# Frontend stage
FROM node:18-alpine AS frontend
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .

# Express stage
FROM node:18-alpine AS express
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY server.js .
COPY utils/auth.js ./utils/

# Python stage
FROM python:3.9-slim AS python
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY pubmed_groq.py .
COPY pubmed_advanced_api_only.py .
COPY chatbot_api.py .
COPY chroma_store ./chroma_store