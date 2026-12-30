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

@test "convert extended regexp with collections" {
    typeset -A data=(
	['[^a-c]']='[^a-c]'
	['([xyz()]|[^a-c{}]){1,3}']='\([xyz()]\|[^a-c{}]\)\{1,3\}'
	['([^[:alpha:]/\(){}]){1,3}']='\([^[:alpha:]/\(){}]\)\{1,3\}'
    )

    for basicRegexp in "${!data[@]}"
    do
	run -0 extendedToBasicRegexp "$basicRegexp" \
	    && assert_output "${data["$basicRegexp"]}" \
	    || fail "$basicRegexp should yield ${data["$basicRegexp"]}"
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
