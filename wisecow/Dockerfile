
# Base image
FROM ubuntu:24.04

# Install application dependencies
RUN apt-get update && apt-get install -y \
    bash \
    netcat-openbsd \
    fortune-mod \
    cowsay \
    && rm -rf /var/lib/apt/lists/*

# Add cowsay to PATH
ENV PATH="/usr/games:${PATH}"

# Set working directory
WORKDIR /app

# Copy application script
COPY wisecow.sh .

# Make script executable
RUN chmod +x wisecow.sh

# Application port
EXPOSE 4499

# Start application
CMD ["./wisecow.sh"]

