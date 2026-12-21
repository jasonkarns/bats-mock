# shellcheck shell=bash

load ../load

# this is the "code under test"
# it would normally be in another file
format_date() {
  date -r 222
}
