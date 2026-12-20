# 01 — Absolute difference

**Hook:** `abs_diff(3, 5)` passes a test written only for `abs_diff(5, 3)`. The proof rejects it.

## Contract

```rattle
#[total]
pub fn abs_diff(a: u8, b: u8) -> u8
ensures { result ≡ specs.abs_diff a b }
```

`specs.abs_diff` is the mathematical absolute difference from `specs/Lib.antt`.

## Buggy

```rattle
a - b
```

`a - b` requires `a ≥ b`. The proof fails because nothing guarantees that. A test like `assert_eq!(abs_diff(5, 3), 2)` passes.

## Fixed

```rattle
if a > b { a - b } else { b - a }
```

Both branches are now provable.

## Expected output

`buggy/run.sh` prints an open goal about `a - b` underflow. `fixed/` build exits 0.
