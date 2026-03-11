load("@bazel_tools//tools/build_defs/repo:local.bzl", "new_local_repository")

def _external_repos_impl(_ctx):
    new_local_repository(
        name = "external_repo",
        path = "external_repo",
        build_file = "//:BUILD.external_repo.bzl",
    )

external_repos = module_extension(
    implementation = _external_repos_impl,
)

