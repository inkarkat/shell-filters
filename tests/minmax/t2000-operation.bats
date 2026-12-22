#!/usr/bin/env bats

load fixture

@test "empty input returns 99" {
    run -99 minmax </dev/null
    assert_output ''

    run -99 minmax ''
    assert_output ''
}

@test "non-numeric input returns 99" {
    run -99 minmax <<<'abc'
    assert_output ''

    run -99 minmax 'abc'
    assert_output ''

    run -99 minmax <<'EOF'
@4711
10x
EOF
    assert_output ''

    run -99 minmax @4711 10x
    assert_output ''
}

@test "single number is returned as both min and max" {
    for value in 0 1 37 -42
    do
	run -0 minmax "$value" \
	    && assert_output "$value $value" \
	    || fail "$value"
    done
}

@test "multiple numbers return min and max" {
    run -0 minmax -4 0 6 -2 7 -3
    assert_output '-4 7'
}

@test "single floating-point number is returned as both min and max" {
    for value in 0.001 1E+12 3.14159 -42.123
    do
	run -0 minmax "$value" \
	    && assert_output "$value $value" \
	    || fail "$value"
    done
}

@test "multiple floating-point numbers return min and max" {
    run -0 minmax 1E-12 -3.14159 -42.123
    assert_output '-42.123 1E-12'
}
