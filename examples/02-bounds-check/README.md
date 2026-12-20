# 02 — Bounds check

**Hook:** `at(&v, 0)` passes. `at(&v, 99)` is where the proof refuses to look away.

## Contract (from the Rattle README)

```rattle
#[total]
pub fn at(&self, index: usize) -> &T
requires { index < length self.now }
ensures { specs.IsAt self.now index result.now }
```

## Buggy

```rattle
unsafe { &*self.buffer.as_ptr().add(index) }
```

No `requires`, no `ensures`. The compiler cannot prove `index` is in bounds.

## Fixed

Add the `requires` clause. Every caller now has to prove the index is valid; the function body is accepted.
