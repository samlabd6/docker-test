From python:3.13

WORKDIR /app

COPY requirements.txt ./

RUN pip install --no-cache-dir -r requirements.txt

COPY /personal-knowledge-notes-api/src /app
#COPY . .

EXPOSE 8080

RUN useradd app
USER app

ENTRYPOINT ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8080"]


