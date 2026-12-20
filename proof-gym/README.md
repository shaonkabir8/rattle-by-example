# Proof Gym

Small "make this verify" tasks. Each folder has a `src/main.rt` with a contract and a body that **does not yet prove**. Your job: change the body or add a `requires` until `rattle build` succeeds.

## Rules

- Do **not** weaken the `ensures` clause.
- Do **not** add `proved = False` or `--unproved`.
- One PR = one task solved or one new task added.

## Tasks

| # | Task | Difficulty |
|---|------|------------|
| 01 | `max` — return the larger of two `u8` | ⭐ |
| 02 | `abs_diff` — absolute difference without underflow | ⭐ |
| 03 | `sat_add` — saturating addition | ⭐⭐ |
| 04 | `clamp` — clamp to `[low, high]` | ⭐⭐ |
| 05 | `sum` — sum a slice without overflow | ⭐⭐⭐ |
