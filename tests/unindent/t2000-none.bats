#!/usr/bin/env bats

load fixture

@test "no input" {
    run -0 unindent </dev/null
    assert_output ''
}

@test "no indent" {
    run -0 unindent <<'EOF'
No indent here.
Nor there.
EOF

    assert_output - <<'EOF'
No indent here.
Nor there.
EOF
}
