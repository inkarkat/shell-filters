#!/usr/bin/env bats

load fixture

@test "just min of multiple numbers" {
    run -0 minmax --min -4 0 6 -2 7 -3
    assert_output '-4'
}

@test "just max of multiple numbers" {
    run -0 minmax --max -4 0 6 -2 7 -3
    assert_output '7'
}
