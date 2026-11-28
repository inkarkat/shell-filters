#!/usr/bin/env bats

load fixture

@test "switch from two leading spaces to one leading tab" {
    run -0 unindent <<'EOF'
  leading spaces
  also here
   three spaces
    four spaces
  back to two
none
  two one more
	leading tab
	also here
		two tabs
				four tabs
	back to one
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
leading tab
also here
	two tabs
			four tabs
back to one
none
	two one more
EOF
}

@test "switch from two leading spaces to one leading space" {
    run -0 unindent <<'EOF'
  leading spaces
  also here
   three spaces
    four spaces
  back to two
none
  two one more
 leading space
 also here
  two spaces
    four spaces
 back to one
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
leading space
also here
 two spaces
   four spaces
back to one
none
 two one more
EOF
}

@test "switch from two leading tabs to one, then to two leading spaces, then to one leading tab" {
    run -0 unindent <<'EOF'
		leading tabs
		also here
			three tabs
				four tabs
		back to two
	just one tab?!
  leading spaces
  also here
   three spaces
    four spaces
  back to two
none
  two one more
	leading tab
	also here
		two tabs
				four tabs
	back to one
none
		two one more
EOF
    assert_output - <<'EOF'
leading tabs
also here
	three tabs
		four tabs
back to two
just one tab?!
leading spaces
also here
 three spaces
  four spaces
back to two
none
two one more
leading tab
also here
	two tabs
			four tabs
back to one
none
	two one more
EOF
}

@test "switch from leading tab + 2 spaces to leading tab" {
    run -0 unindent <<'EOF'
	  leading indent
	  also here
	    two more spaces
	          ten more spaces
	  back to original
	leading tab
	also here
		two tabs
				four tabs
	back to one
none
		two one more
EOF
    assert_output - <<'EOF'
leading indent
also here
  two more spaces
        ten more spaces
back to original
leading tab
also here
	two tabs
			four tabs
back to one
none
	two one more
EOF
}
