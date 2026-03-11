load("//:my_test_rules.bzl", "my_test_rule")

my_test_rule(
    name = "my_target",
    src = "@external_repo//:test.sh",
)

my_test_rule(
    name = "my_target2",
    src = ":my_target.test",
)
