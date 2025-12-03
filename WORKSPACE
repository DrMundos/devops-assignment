workspace(name = "devops_assignment")

# Load rules for NodeJS
load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")

# rules_nodejs (build nodejs code)
http_archive(
    name = "npm_bazel_nodejs",
    sha256 = "d1aedc98da8fd868304804c6e4032b82d6460206dcfb0a36139635119e3872fb",
    urls = ["https://github.com/bazelbuild/rules_nodejs/releases/download/5.8.0/rules_nodejs-5.8.0.zip"],
)

load("@npm_bazel_nodejs//:index.bzl", "nodejs_repositories")

nodejs_repositories(
    node_version = "18.16.0",
    yarn_version = "1.22.19",
)

# rules_docker (build container images)
http_archive(
    name = "io_bazel_rules_docker",
    sha256 = "6ba4afadbb5f713dd5a7e63a4d52a426767d6570e43f4e0d919d6d482b70f339",
    strip_prefix = "rules_docker-0.27.0",
    urls = ["https://github.com/bazelbuild/rules_docker/releases/download/v0.27.0/rules_docker-v0.27.0.tar.gz"],
)

load("@io_bazel_rules_docker//repositories:repositories.bzl", container_repositories = "repositories")

container_repositories()

load("@io_bazel_rules_docker//nodejs:image.bzl", "nodejs_image")
