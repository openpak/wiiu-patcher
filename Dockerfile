# Build toolchain only. Match the caller UID to the mounted source and output directories.
FROM ghcr.io/wiiu-env/devkitppc:20260504@sha256:68785e7d75b070b0aea03272b61f36dd2fddfda4f442cdf0e27b168bd36a09fb

COPY --from=ghcr.io/wiiu-env/libnotifications:20260404@sha256:bb43d7fae8c02dd7bb3e58b103a82407a9528c2221ab7f5928dada3ec79378f8  /artifacts $DEVKITPRO
COPY --from=ghcr.io/wiiu-env/libfunctionpatcher:20260331@sha256:7bbe5284b6bc74b03f56b331681026454dbc5f131057110437f8b5467f622fb8 /artifacts $DEVKITPRO
COPY --from=ghcr.io/wiiu-env/libcurlwrapper:20260331@sha256:163e657d7879cf29bfc34162ea31dd5b26d4d50f6cbea6e0db56ed3ecae82b56 /artifacts $DEVKITPRO
COPY --from=ghcr.io/wiiu-env/libkernel:20260331@sha256:181af17c26db0a1092ff7b56dfeb3663fd1430c08ee99dd263d802ac7363176d /artifacts $DEVKITPRO
COPY --from=ghcr.io/wiiu-env/libmocha:20260331@sha256:286a7890b237a2914c576d74d3744a11457ea088bf1c0177683d2147c287accf /artifacts $DEVKITPRO
COPY --from=ghcr.io/wiiu-env/wiiumodulesystem:20260418@sha256:d63530318ee11912fa988de1eccfaa4a8495137847432e5d3622873ee5afb3bb /artifacts $DEVKITPRO
COPY --from=ghcr.io/wiiu-env/wiiupluginsystem:20260503@sha256:e772e5ce36c41ff20835f74d8caafd49b57aa28a46ed148be43218a3a265c2f0 /artifacts $DEVKITPRO

WORKDIR /app
CMD make -f Makefile -j$(nproc)
