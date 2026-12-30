#!/usr/bin/env bats

load fixture

@test "convert basic regexp argument" {
    typeset -A data=(
	['literal_text']='literal_text'
	['^foo.*bar$']='^foo.*bar$'
	['\^fo\+bar\?\$']='\^fo+bar?\$'
	['fo+++++bar']='fo\+\+\+\+\+bar'
	['fo\\\\\\bar']='fo\\\\\\bar'
	['fo\\\+\\\\bar']='fo\\+\\\\bar'
	['Ba\+s\(e\|ic\)+++Reg+++Exp\?????']='Ba+s(e|ic)\+\+\+Reg\+\+\+Exp?\?\?\?\?'
	['^\(foo\|bar\)\{1,3\}baz\?']='^(foo|bar){1,3}baz?'
    )

    for basicRegexp in "${!data[@]}"
    do
	run -0 basicToExtendedRegexp "$basicRegexp" \
	    && assert_output "${data["$basicRegexp"]}" \
	    || fail "$basicRegexp should yield ${data["$basicRegexp"]}"
    done
}

@test "convert basic regexp with collections" {
    typeset -A data=(
	['[^a-c]']='[^a-c]'
	['\([xyz()]\|[^a-c{}]\)\{1,3\}']='([xyz()]|[^a-c{}]){1,3}'
	['\([^[:alpha:]/\(){}]\)\{1,3\}']='([^[:alpha:]/\(){}]){1,3}'
    )

    for basicRegexp in "${!data[@]}"
    do
	run -0 basicToExtendedRegexp "$basicRegexp" \
	    && assert_output "${data["$basicRegexp"]}" \
	    || fail "$basicRegexp should yield ${data["$basicRegexp"]}"
    done
}

@test "convert basic regexps from stdin" {
    run -0 basicToExtendedRegexp <<'EOF'
^foo.*bar$

^\(foo\|bar\)\{1,3\}baz\?
EOF
    assert_output - <<'EOF'
^foo.*bar$

^(foo|bar){1,3}baz?
EOF
}

@test "convert basic regexps from file" {
    run -0 basicToExtendedRegexp -- <(cat <<'EOF'
^foo.*bar$
^\(foo\|bar\)\{1,3\}baz\?
EOF
)
    assert_output - <<'EOF'
^foo.*bar$
^(foo|bar){1,3}baz?
EOF
}
