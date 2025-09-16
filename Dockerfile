FROM tensorflow/tensorflow:1.5.0-py3

WORKDIR /app

# Install additional system dependencies if needed
RUN apt-get update && apt-get install -y \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

# Install additional Python packages compatible with TensorFlow 1.5
RUN pip install --no-cache-dir \
    pandas==0.23.4 \
    keras==2.2.4

# Create a non-root user
RUN useradd -m -s /bin/bash tfuser
RUN chown -R tfuser:tfuser /app
USER tfuser

# Copy your application files (uncomment and modify as needed)
COPY --chown=tfuser:tfuser pMTnet.py /app/pMTnet.py
COPY --chown=tfuser:tfuser input.csv /app/input.csv
COPY --chown=tfuser:tfuser library /app/library
COPY --chown=tfuser:tfuser data /app/data
COPY --chown=tfuser:tfuser runme.sh /app/runme.sh
RUN mkdir /app/output_dir

# Default command - you can override this when running the container
CMD ["python", "pMTnet.py", "-input", "input.csv", "-library", "library", "-output", "output_dir", "-output_log", "output.log"]

