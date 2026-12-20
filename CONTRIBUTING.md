# Contributing

Thanks for helping make Rattle's proof failures visible.

## Ways to contribute

1. **Add an example** — a tiny function where a unit test passes but the proof fails, plus the fixed version.
2. **Solve a Proof Gym task** — change only the body or add a `requires`.
3. **Improve an explainer** — clarify why a proof obligation exists.

## Example checklist

- [ ] `buggy/` passes `rattle build --unproved` (tests pass).
- [ ] `buggy/` fails `rattle build` (proof fails).
- [ ] `fixed/` passes `rattle build`.
- [ ] `README.md` states the contract and the exact failing goal.
- [ ] `expected-output.txt` is reproducible.

## Do not

- Weaken an `ensures` clause to make a proof pass.
- Add `proved = False` or use `--unproved` in the fixed version.
- Claim production readiness. Rattle is a research preview.
