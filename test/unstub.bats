#!/usr/bin/env bats

setup() {
  load test_helper
}

@test "reports missing invocations" {
  stub foo "echo one" "echo two"
  foo

  run unstub foo
  [ "$status" -eq 1 ]
  [[ "$output" == *"foo: expected 2 invocations, got 1"* ]]
}

@test "suggests debug logging when an invoked stub fails" {
  stub foo "echo one" "echo two"
  foo

  run unstub foo
  [[ "$output" == *"re-run test with FOO_STUB_DEBUG=3 to log"* ]]
}

@test "doesn't suggest debug logging when the stub was never invoked" {
  stub foo "echo one"

  run unstub foo
  [ "$status" -eq 1 ]
  [[ "$output" == *"foo: expected 1 invocations, got 0"* ]]
  [[ "$output" != *"re-run test"* ]]
}

@test "logs invocations with a stub: prefix, but not unstub" {
  export FOO_STUB_DEBUG=4
  exec 4>"$BATS_TEST_TMPDIR/debug.log"
  stub foo "echo one"
  foo bar

  unstub foo
  exec 4>&-
  [ "$(cat "$BATS_TEST_TMPDIR/debug.log")" == 'stub: foo bar' ]
}
