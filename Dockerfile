FROM python:3.11-slim@sha256:460ebf263e489b10d56154d7e3f4380623a3dbbb28c1c71d49a0a9766864801d
LABEL org.opencontainers.image.source="https://github.com/vmd1-lab/oci-reboot-controller" \
      org.opencontainers.image.description="OCI node reboot controller"
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1 PIP_NO_CACHE_DIR=1 PIP_DISABLE_PIP_VERSION_CHECK=1
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY controller.py .
USER 65532:65532
CMD ["python", "/app/controller.py"]
