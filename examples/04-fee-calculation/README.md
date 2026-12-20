# 04 — Fee calculation

**Hook:** A fee that rounds down for every test case except the one where `amount * bps` lands on a half-cent.

## Contract (from a community Rattle example)

```rattle
#[total]
pub fn fee(amount: u64, bps: u64) -> u64
requires { bps ≤ 10000 }
ensures { result ≡ (amount * bps + 5000) / 10000 }
```

## Buggy

```rattle
amount * bps / 10000
```

Missing the `+ 5000` rounding term. Unit tests with `amount = 1000, bps = 100` pass; the proof fails because the result is not the rounded fee for all inputs.
