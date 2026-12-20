# 03 — Saturating add

**Hook:** `sat_add(10, 20)` is fine. `sat_add(250, 10)` is where wrapping looks like a feature until the contract disagrees.

## Contract

```rattle
#[total]
pub fn sat_add(a: u8, b: u8) -> u8
ensures { result ≡ specs.sat_add a b }
```

## Buggy

```rattle
a.wrapping_add(b)
```

Wrapping is not saturating. The proof fails for `a + b > 255`.

## Fixed

```rattle
if a > 255 - b { 255 } else { a + b }
```

The `255 - b` guard makes the addition overflow-free.
