#!/usr/bin/env bats

load fixture

@test "remove leading space in first line in next line" {
    run -0 unindent <<'EOF'
 leading space
 also here
EOF
    assert_output - <<'EOF'
leading space
also here
EOF
}

@test "remove leading space in first line in following lines" {
    run -0 unindent <<'EOF'
 leading space
 also here
  two spaces
    four spaces
 back to one
none
  two one more
EOF
    assert_output - <<'EOF'
leading space
also here
 two spaces
   four spaces
back to one
none
 two one more
EOF
}

@test "remove two leading spaces in first line in following lines" {
    run -0 unindent <<'EOF'
  leading spaces
  also here
   three spaces
    four spaces
  back to two
none
  two one more
EOF
    assert_output - <<'EOF'
leading spaces
also here
 three spaces
  four spaces
back to two
none
two one more
EOF
}

@test "remove leading tab in first line in following lines" {
    run -0 unindent <<'EOF'
	leading tab
	also here
		two tabs
				four tabs
	back to one
none
		two one more
EOF
    assert_output - <<'EOF'
leading tab
also here
	two tabs
			four tabs
back to one
none
	two one more
EOF
}

@test "remove leading tab + 2 spaces in first line in following lines" {
    run -0 unindent <<'EOF'
	  leading indent
	  also here
	    two more spaces
	          ten more spaces
	  back to original
EOF
    assert_output - <<'EOF'
leading indent
also here
  two more spaces
        ten more spaces
back to original
EOF
}
