#!/usr/bin/env bats

load fixture

@test "min and max with custom separator" {
    for separator in '' '  ' ' - ' X $'\t' $'\n'
    do
	run -0 minmax --separator "$separator" -4 0 6 -2 7 -3 \
	    && assert_output "-4${separator}7" \
	    || fail "$separator"
    done
}
