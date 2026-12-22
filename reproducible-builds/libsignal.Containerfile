# Builds libsignal's JNI library from Signal's source, for Linux architectures their published jar doesn't include.
FROM docker.io/library/rust:1-slim-bookworm
ARG LIBSIGNAL_VERSION
# The commit of the version in the libsignal-version file; update them together.
ARG LIBSIGNAL_COMMIT="b248c7c0fff748b3a105cdd224e9205144996b6c"
ARG CARGO_BUILD_JOBS
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates git build-essential clang libclang-dev cmake protobuf-compiler libprotobuf-dev python3
WORKDIR /libsignal
RUN git clone -q --depth 1 --branch "v$LIBSIGNAL_VERSION" https://github.com/signalapp/libsignal . \
    && test "$(git rev-parse HEAD)" = "$LIBSIGNAL_COMMIT" \
    && rustup toolchain install --profile minimal "$(cat rust-toolchain)"
RUN java/build_jni.sh desktop \
    && mkdir /out \
    && cp java/client/src/main/resources/libsignal_jni_a*64.so /out/ \
    && strip --strip-debug /out/*.so
CMD ["cp", "-r", "/out/.", "/dist/"]
