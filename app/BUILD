load("@npm_bazel_nodejs//:index.bzl", "nodejs_binary")
load("@io_bazel_rules_docker//nodejs:image.bzl", "nodejs_image")

# Build the NodeJS backend as a runnable binary
nodejs_binary(
    name = "backend",
    entry_point = "backend/server.js",
    data = [
        "backend/package.json",
        "backend/package-lock.json",
        "backend/",
        "frontend/",
    ],
)

# Build a container image that includes the backend
nodejs_image(
    name = "container",
    binary = ":backend",
    entry_point = "backend/server.js",
    tars = [],
    ports = ["3000"],
)
