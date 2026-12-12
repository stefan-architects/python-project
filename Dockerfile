FROM python:latest

LABEL version="1.0.0" \
      maintainer="Stefan Moore" \
      description="Python Base Image" \
      purpose="base dockerfile" \
      os="Ubuntu" \
      environment="lab" \

# Install pip and dependencies
RUN python -m pip install --upgrade pip && \
    python -m pip install --no-cache-dir \
        boto3 \
        ipython

# Verify Python, pip, venv, boto3, and IPython
RUN python --version && \
    python -m pip --version && \
    python -m venv --help && \
    python -m pip show boto3 && \
    ipython --version

# Default command
CMD ["bash"]