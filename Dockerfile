FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    gcc g++ make python3 python3-pip

WORKDIR /app

COPY bgmi_killer.c .
RUN gcc -O3 -pthread -o bgmi_killer bgmi_killer.c -lpthread

COPY bgmi_api.py .
COPY requirements.txt .
RUN pip3 install -r requirements.txt

EXPOSE 8080

CMD ["python3", "bgmi_api.py"]