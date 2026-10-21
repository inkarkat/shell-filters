#!/usr/bin/env bats

load fixture

@test "convert extended regexp argument" {
    typeset -A data=(
	['literal_text']='literal_text'
	['^foo.*bar$']='^foo.*bar$'
	['\^fo+bar?\$']='\^fo\+bar\?\$'
	['fo\+\+\+\+\+bar']='fo+++++bar'
	['fo\\\\\\bar']='fo\\\\\\bar'
	['fo\\+\\\\bar']='fo\\\+\\\\bar'
	['Ba+s(e|ic)\+\+\+Reg\+\+\+Exp?\?\?\?\?']='Ba\+s\(e\|ic\)+++Reg+++Exp\?????'
	['^(foo|bar){1,3}baz?']='^\(foo\|bar\)\{1,3\}baz\?'
    )

    for extendedRegexp in "${!data[@]}"
    do
	run -0 extendedToBasicRegexp "$extendedRegexp" \
	    && assert_output "${data["$extendedRegexp"]}" \
	    || fail "$extendedRegexp should yield ${data["$extendedRegexp"]}"
    done
}

@test "convert extended regexps from stdin" {
    run -0 extendedToBasicRegexp <<'EOF'
^foo.*bar$

^(foo|bar){1,3}baz?
EOF
    assert_output - <<'EOF'
^foo.*bar$

^\(foo\|bar\)\{1,3\}baz\?
EOF
}

@test "convert extended regexps from file" {
    run -0 extendedToBasicRegexp -- <(cat <<'EOF'
^foo.*bar$
^(foo|bar){1,3}baz?
EOF
)
    assert_output - <<'EOF'
^foo.*bar$
^\(foo\|bar\)\{1,3\}baz\?
EOF
}
