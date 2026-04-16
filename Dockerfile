FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    cmake build-essential libopenblas-dev git curl \
    && rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/ggerganov/llama.cpp /llama.cpp && \
    cd /llama.cpp && \
    cmake -B build \
        -DGGML_BLAS=ON \
        -DGGML_BLAS_VENDOR=OpenBLAS \
        -DGGML_RPC=ON \
        -DCMAKE_BUILD_TYPE=Release && \
    cmake --build build -j4 && \
    cp build/bin/llama-rpc-server /usr/local/bin/ && \
    cp build/bin/llama-server /usr/local/bin/ && \
    rm -rf /llama.cpp

EXPOSE 8080 50052

CMD ["llama-rpc-server", "--host", "0.0.0.0", "--port", "50052"]
