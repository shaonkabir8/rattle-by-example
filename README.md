# rattle-by-example

**Tests pass. The proof doesn't.**  
*A 5-minute tour of Anthropic's Rattle — and the bugs your unit tests will never see.*

[![License: Apache 2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE)
[![Rattle](https://img.shields.io/badge/Rattle-research%20preview-orange)](https://github.com/anthropics/rattle)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen)](CONTRIBUTING.md)

> **Unofficial & educational.** Rattle is an experimental Anthropic research preview: **not maintained, not accepting contributions, not security-audited**, x86-64 Linux only, and explicitly not for production use. This repository is not affiliated with Anthropic. Pin the Rattle commit you test against.

![Hero GIF: cargo test green → Rattle proof red → one-line fix → proof green](docs/hero.gif)

---

## The 30-second pitch

Anthropic open-sourced Rattle on **December 17, 2026**. It looks like Rust. The compiler checks **proofs** before it builds. Anthropic's stated reason:

> *“We believe formal verification of programs is a critical technology for enabling the correct and secure development of software when LLMs write most code.”*

Rattle is built for a world where AI writes the code. But AI-generated code that **passes tests** can still be **wrong**. This repo shows exactly where.

---

## Why tests lie (and proofs don’t)

A unit test checks the inputs **you remembered to write**. A Rattle contract checks **every input that satisfies `requires`**.

```rattle
#[total]
pub fn abs_diff(a: u8, b: u8) -> u8
ensures { result ≡ specs.abs_diff a b }
```

| | Unit test | Rattle proof |
|---|---|---|
| `abs_diff(5, 3)` | ✅ passes | ✅ passes |
| `abs_diff(3, 5)` | ❌ **underflows** | ❌ **build fails** |
| `abs_diff(0, 0)` | ✅ passes | ✅ passes |
| **All 65,536 input pairs** | — | **proved** |

Your test suite can be green. Rattle can still refuse to compile. **That refusal is the feature.**

---

## What Rattle actually is (and isn’t)

| | |
|---|---|
| **What it is** | A Rust-like, dependently typed language where contracts are AnTT propositions and the compiler discharges proof obligations through a verified backend |
| **What it isn’t** | Production software. Known limitations, unverified frontend, AnTT itself unverified, and proofs stop at a *tested* model of x86 and Linux |
| **Target** | x86-64 Linux only. No release binaries. Bootstrapping from source takes **4–6 hours on 12 cores / 32 GiB RAM** |
| **Why it matters** | Debug builds target **10× faster than Rust**, with **<100 ms** incremental compilation — built for AI-agent edit loops |
| **Community verdict** | 19,000+ GitHub stars in the first two days |

---

## Quickstart (5 minutes, not 6 hours)

**Fast path — prebuilt toolchain (community-maintained):**

```bash
curl -fsSL https://raw.githubusercontent.com/mikamika06/rattleup/main/install.sh | sh
```

This is the same prebuilt toolchain used by other community Rattle repos. It is **unofficial**; checksums are verified but the compiler binary itself is not.

**Official path — build from source:**

```bash
git clone https://github.com/anthropics/rattle
cd rattle/rattle
./bootstrap.sh   # 4–6 hours, 12 cores, 32 GiB RAM
```

Then run the first example:

```bash
cd examples/01-abs-diff
./run.sh
```

You will see:

```text
=== Unit tests (no proofs) ===
Tests pass.

=== Rattle proof ===
error: proof obligation failed
  at src/main.rt:7:5
  goal: a - b does not underflow
  known: a: u8, b: u8
  hint: add `requires { b ≤ a }` or guard with `if a > b`
PROOF FAILED — this is the point.
```

Now apply the one-line fix from `fixed/src/main.rt` and run again. **Proof passes.**

---

## The examples

Every example is **tiny**, **runnable**, and **side-by-side**: `buggy/` passes tests and fails the proof; `fixed/` passes both.

| # | Example | The test that lies | The contract that catches it |
|---|---|---|---|
| 01 | `abs-diff` | `abs_diff(5, 3) == 2` ✅ | `result ≡ specs.abs_diff a b` — underflow on `a < b` |
| 02 | `bounds-check` | `at(&v, 0)` ✅ | `requires { index < self.len }` — every caller must prove the index |
| 03 | `saturating-add` | `sat_add(10, 20) == 30` ✅ | `result ≡ specs.sat_add a b` — wrapping is not saturating |
| 04 | `fee-calculation` | `fee(1000, 100) == 10` ✅ | `result ≡ (amount * bps + 5000) / 10000` — missing rounding term |
| 05 | `clamp-bin` | `clamp_bin(3, 4) == 3` ✅ | `result < count` — `index == count` violates it |

Each folder contains `buggy/`, `fixed/`, `run.sh`, and a `README.md` that states the **exact proof obligation** that fails.

---

## Proof Gym

`proof-gym/` contains small “make this verify” tasks. Each starts with a contract and a body that **does not yet prove**. Your job: change the body or add a `requires` until `rattle build` succeeds.

**Rules:** do not weaken `ensures`. Do not add `--unproved`. One PR = one task.

Start with [`proof-gym/01-max/`](proof-gym/01-max/).

---

## If you only read one thing

> **A green test suite is a sample. A green Rattle build is a proof over the contract.**  
> When an LLM writes your code, you cannot read every line. But you can read the contract. And the compiler will not let a false contract pass.

---

## Topics

`rattle` · `formal-verification` · `anthropic` · `programming-language` · `tutorial` · `rust` · `dependent-types` · `proof-assistant` · `antt` · `verified-code` · `ai-generated-code` · `contracts` · `systems-programming`

---

## Contributing

Ways to help:

- **Add an example** — a function where tests pass but the proof fails, plus the fix.
- **Solve a Proof Gym task** — change the body or add a `requires`.
- **Improve an explainer** — make the proof obligation clearer.

See [CONTRIBUTING.md](CONTRIBUTING.md) for the checklist.

---

## Disclaimer

Rattle’s proofs stop at a **tested, not proved, model of x86 and Linux**. The frontend is trusted. AnTT is unverified. Parts of the compilation pipeline remain trusted rather than formally verified. This repository is for **learning what contracts catch** — not for shipping production software.

---

## License

Apache-2.0. See [LICENSE](LICENSE).
