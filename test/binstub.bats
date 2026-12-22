#!/usr/bin/env bats

setup() {
  load test_helper
}

@test "keeps run state in TMPDIR when the run file isn't set" {
  stub foo "echo one" "echo two"
  unset FOO_STUB_RUN

  TMPDIR="$BATS_TEST_TMPDIR" foo
  [ -e "$BATS_TEST_TMPDIR/foo-stub-run" ]

  run env TMPDIR="$BATS_TEST_TMPDIR" foo
  [ "$output" == 'two' ]
}
