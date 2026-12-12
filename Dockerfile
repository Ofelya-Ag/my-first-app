FROM python:3.9-slim

WORKDIR /app

# Պատճենում ենք requirements.txt-ն և տեղադրում Flask-ը
COPY requirements.txt .
RUN pip install -r requirements.txt

# Պատճենում ենք հիմնական կոդը
COPY app.py .

# Բացում ենք 5000 պորտը
EXPOSE 5000

# Գործարկում ենք ծրագիրը
CMD ["python", "app.py"]