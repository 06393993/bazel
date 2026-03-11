def _my_test_rule_impl(ctx):
    script_file = ctx.actions.declare_file(ctx.label.name + ".sh")
    script_contents = [
        "#!/bin/bash",
        "set -e",
        "cp -rf $1 $2",
    ]
    script_contents.append("")

    ctx.actions.write(
        output = script_file,
        content = "\n".join(script_contents),
        is_executable = True,
    )

    out_file = ctx.outputs.test_out

    args = ctx.actions.args()
    args.add(ctx.attr.src[DefaultInfo].files.to_list()[0])
    args.add(out_file)

    ctx.actions.run(
        outputs = [out_file],
        inputs = ctx.attr.src[DefaultInfo].files.to_list(),
        executable = script_file,
        arguments = [args],
        mnemonic = "TestAction",
    )

    transitive_files = [ctx.attr.src[DefaultInfo].files]
    files = depset([script_file, out_file], transitive = transitive_files)
    return [DefaultInfo(
        files = files,
        runfiles = ctx.runfiles(transitive_files = files, collect_default = True),
    )]

my_test_rule = rule(
    implementation = _my_test_rule_impl,
    attrs = {
        "src": attr.label(allow_files = True),
    },
    outputs = {
        "test_out": "%{name}.test",
    },
)