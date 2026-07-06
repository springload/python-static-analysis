FROM python:3.14-slim AS static-analysis

WORKDIR /project
COPY requirements/static_analysis.txt requirements/static_analysis.txt
RUN pip install -r requirements/static_analysis.txt
COPY safety-shim.sh /usr/local/bin/safety

RUN apt-get update && apt-get install -y \
    git \
    wget \
    && rm -rf /var/lib/apt/lists/*
COPY . /project
# Git ≥2.35.2 blocks repo access across users. The checkout step runs as
# the Actions runner user, but this step runs as root inside docker:dind.
RUN git config --global --add safe.directory /project
