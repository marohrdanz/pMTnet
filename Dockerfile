FROM tensorflow/tensorflow:1.5.0-py3
##
## WARNING: this container is running ubuntu 16.04.3 which
##          reached end of standars support in April 2021
##          https://documentation.ubuntu.com/project/release-team/list-of-releases/

WORKDIR /app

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
COPY --chown=tfuser:tfuser library /app/library
COPY --chown=tfuser:tfuser data /app/data

RUN mkdir /app/example_results

# Default command - you can override this when running the container
CMD ["python", "pMTnet.py", "-input", "test/input/test_input.csv", "-library", "library", "-output", "example_results", "-output_log", "example_results/output.log"]

