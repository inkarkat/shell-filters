#!/usr/bin/env bats

load fixture

@test "decapitalize except CamelCase, ALLCAPS, and STRangecaps" {
    run -0 decapitalize <<<'My Foobar has FooBar is FOOBAR and FOo'
    assert_output 'my foobar has FooBar is FOOBAR and FOo'
}
