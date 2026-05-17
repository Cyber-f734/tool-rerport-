FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1     PYTHONUNBUFFERED=1     PATH="/root/go/bin:${PATH}"

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends     git curl ca-certificates perl golang-go     && rm -rf /var/lib/apt/lists/*

# Install Nuclei. If this fails due to network restrictions, Recon47 still works with --no-nuclei.
RUN go install -v github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest || true

# Install Nikto from source. If this fails, Recon47 still works with --no-nikto.
RUN git clone --depth 1 https://github.com/sullo/nikto.git /opt/nikto || true     && ln -sf /opt/nikto/program/nikto.pl /usr/local/bin/nikto || true

COPY requirements.txt setup.py MANIFEST.in README.md LICENSE ./
COPY recon47 ./recon47

RUN pip install --no-cache-dir -r requirements.txt && pip install --no-cache-dir -e .

VOLUME ["/app/reports"]
ENTRYPOINT ["recon47"]
CMD ["--help"]
