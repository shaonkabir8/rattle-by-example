# 05 — Clamp bin

**Hook:** `clamp_bin(3, 4)` returns 3. `clamp_bin(4, 4)` returns 4 — violating `result < count`.

## Contract

```rattle
#[total]
pub fn clamp_bin(index: u64, count: u64) -> u64
requires { 0 < count }
ensures { result < count }
```

## Buggy

```rattle
if index < count { index } else { index }
```

When `index == count`, the result is `count`, violating `result < count`.

## Fixed

```rattle
if index < count { index } else { count - 1 }
```
