#!/usr/bin/env bats

load fixture

@test "capitalize except common articles, prepositions, and conjunctions" {
    run -0 capitalize <<<'my shell is a nice 72 x 11 for real'
    assert_output 'My Shell is a Nice 72 x 11 for Real'
}
