#!/usr/bin/env bats

load '../load'

@test "matches a quoted argument containing spaces" {
  stub ssh "'a b' : echo matched"

  run ssh "a b"
  [ "$output" == 'matched' ]

  unstub ssh
}
