#!/usr/bin/env bats

load fixture

@test "remove leading space in second line in next line" {
    run -0 unindent <<'EOF'
unindented
 leading space
 also here
EOF
    assert_output - <<'EOF'
unindented
leading space
also here
EOF
}

@test "remove leading space in third line in following lines" {
    run -0 unindent <<'EOF'
unindented
also unindented
 leading space
 also here
  two spaces
    four spaces
 back to one
none
  two one more
EOF
    assert_output - <<'EOF'
unindented
also unindented
leading space
also here
 two spaces
   four spaces
back to one
none
 two one more
EOF
}
