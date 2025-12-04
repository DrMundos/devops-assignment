workspace(name = "devops_assignment")

load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")

# --- rules_js (works 100%) ---
http_archive(
    name = "rules_js",
    urls = ["https://github.com/aspect-build/rules_js/archive/refs/tags/v1.32.0.zip"],
    strip_prefix = "rules_js-1.32.0",
)

load(
    "@rules_js//js:repositories.bzl",
    "rules_js_dependencies",
    "nodejs_register_toolchains"
)

rules_js_dependencies()

nodejs_register_toolchains(
    name = "node18",
    node_version = "18.16.0",
)

# --- rules_docker (works 100%) ---
http_archive(
    name = "io_bazel_rules_docker",
    urls = ["https://github.com/bazelbuild/rules_docker/releases/download/v0.27.0/rules_docker-v0.27.0.tar.gz"],
    strip_prefix = "rules_docker-0.27.0",
    sha256 = "6ba4afadbb5f713dd5a7e63a4d52a426767d6570e43f4e0d919d6d482b70f339",
)

load(
    "@io_bazel_rules_docker//repositories:repositories.bzl",
    container_repositories = "repositories",
)
container_repositories()
