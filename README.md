# 🦀 rattle-by-example

### **Tests pass. The proof doesn't.**

*A 5-minute tour of Anthropic's Rattle — and the bugs your unit tests will never see.*

[![License: Apache 2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE)
[![Rattle](https://img.shields.io/badge/Rattle-research%20preview-orange)](https://github.com/anthropics/rattle)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen)](CONTRIBUTING.md)
[![GitHub stars](https://img.shields.io/github/stars/shaonkabir8/rattle-by-example?style=social)](https://github.com/shaonkabir8/rattle-by-example/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/shaonkabir8/rattle-by-example?style=social)](https://github.com/shaonkabir8/rattle-by-example/network)
[![Made with Rattle](https://img.shields.io/badge/made%20with-Rattle-ff6b35)](https://github.com/anthropics/rattle)
[![Awesome](https://awesome.re/badge.svg)](https://awesome.re)

> [!WARNING]
> **Unofficial & educational.** Rattle is an experimental Anthropic research preview: **not maintained, not accepting contributions, not security-audited**, x86-64 Linux only, and explicitly not for production use. This repository is not affiliated with Anthropic. Pin the Rattle commit you test against.

<p align="center">
  <img src="docs/hero.gif" alt="cargo test green → Rattle proof red → one-line fix → proof green" width="800">
</p>

<p align="center">
  <b>⭐ If a green test suite has ever fooled you, star this repo. ⭐</b>
</p>

---

## 📖 Table of Contents

- [⚡ TL;DR](#-tldr)
- [🎯 Why this repo exists](#-why-this-repo-exists)
- [🧠 The 30-second pitch](#-the-30-second-pitch)
- [🔥 Why tests lie (and proofs don't)](#-why-tests-lie-and-proofs-dont)
- [🧭 What Rattle actually is (and isn't)](#-what-rattle-actually-is-and-isnt)
- [🚀 Quickstart (5 minutes, not 6 hours)](#-quickstart-5-minutes-not-6-hours)
- [📚 The examples](#-the-examples)
- [🏋️ Proof Gym](#-proof-gym)
- [💡 If you only read one thing](#-if-you-only-read-one-thing)
- [❓ FAQ](#-faq)
- [🗺️ Roadmap](#-roadmap)
- [🤝 Contributing](#-contributing)
- [👥 Contributors](#-contributors)
- [📈 Star history](#-star-history)
- [🔗 Related projects](#-related-projects)
- [📝 Disclaimer](#-disclaimer)
- [📄 License](#-license)

---

## ⚡ TL;DR

> **A green test suite is a sample. A green Rattle build is a proof over the contract.**
>
> Your AI writes the code. You can't read every line. But you *can* read the contract — and the compiler won't let a false one pass.

```bash
git clone https://github.com/shaonkabir8/rattle-by-example
cd rattle-by-example/examples/01-abs-diff
./run.sh
```

**One command. Five examples. Proof obligations that tests can't see.**

---

## 🎯 Why this repo exists

On **December 17, 2026**, Anthropic open-sourced **Rattle** — a Rust-like language that checks *proofs* before it builds. Within 48 hours it had **19,000+ GitHub stars** and a community asking the same question:

> *"Cool, but what does it actually catch that my tests don't?"*

This repo answers that question with **runnable, side-by-side examples** — every one of them a function where:

- ✅ Unit tests are **green**
- ❌ The Rattle proof is **red**
- 🔧 A **one-line fix** makes both green

If you've ever shipped a bug that passed CI, this repo is for you.

---

## 🧠 The 30-second pitch

Anthropic's stated reason for building Rattle:

> *"We believe formal verification of programs is a critical technology for enabling the correct and secure development of software when LLMs write most code."*

Rattle is built for a world where AI writes the code. But AI-generated code that **passes tests** can still be **wrong**. This repo shows exactly where — and how a compiler catches it before the bug does.

---

## 🔥 Why tests lie (and proofs don't)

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

---

## 🧭 What Rattle actually is (and isn't)

| | |
|---|---|
| **What it is** | A Rust-like, dependently typed language where contracts are AnTT propositions and the compiler discharges proof obligations through a verified backend |
| **What it isn't** | Production software. Known limitations, unverified frontend, AnTT itself unverified, and proofs stop at a *tested* model of x86 and Linux |
| **Target** | x86-64 Linux only. No release binaries. Bootstrapping from source takes **4–6 hours on 12 cores / 32 GiB RAM** |
| **Why it matters** | Debug builds target **10× faster than Rust**, with **<100 ms** incremental compilation — built for AI-agent edit loops |
| **Community verdict** | 19,000+ GitHub stars in the first two days |

> 💡 **The bigger picture:** Rattle isn't just a verification tool — it's an experiment in *what a compiler looks like when the human writes contracts instead of code*. The examples here are small on purpose. The ideas scale.

---

## 🚀 Quickstart (5 minutes, not 6 hours)

### Prerequisites

- x86-64 Linux (WSL2 works)
- ~40 GiB free disk if building from source
- `git`, `curl`, `bash`

### ⚡ Fast path — prebuilt toolchain (community-maintained)

```bash
curl -fsSL https://raw.githubusercontent.com/mikamika06/rattleup/main/install.sh | sh
```

> [!NOTE]
> This is the same prebuilt toolchain used by other community Rattle repos. It is **unofficial** — checksums are verified, but the compiler binary itself is not. The official path is below.

### 🛠️ Official path — build from source

```bash
git clone https://github.com/anthropics/rattle
cd rattle/rattle
./bootstrap.sh   # 4–6 hours, 12 cores, 32 GiB RAM
```

### ▶️ Run the first example

```bash
cd examples/01-abs-diff
./run.sh
```

You'll see tests pass, the proof fail, and a hint telling you *exactly* what to change. Then open `fixed/src/main.rt` and run again. **Proof passes.**

### 🧯 Troubleshooting

<details>
<summary>Install script fails on ARM / macOS</summary>

Rattle is **x86-64 Linux only** at this time. Use an x86-64 Linux VM, a container, or WSL2.
</details>

<details>
<summary><code>rattle: command not found</code> after install</summary>

Make sure `~/.rattle/bin` (or the directory printed by the installer) is on your `PATH`. Open a new shell and retry.
</details>

<details>
<summary>Bootstrap takes longer than 6 hours</summary>

That's expected on smaller machines. The official estimate is 4–6 hours on **12 cores / 32 GiB RAM**. If you're patient, let it run — don't kill it mid-stage.
</details>

<details>
<summary>Proof fails on an example but tests pass — is that a bug?</summary>

**No — that's the point.** Read the example's `README.md`; it states the exact proof obligation that fails and the one-line fix.
</details>

---

## 📚 The examples

Every example is **tiny**, **runnable**, and **side-by-side**: `buggy/` passes tests and fails the proof; `fixed/` passes both.

| # | Example | The test that lies | The contract that catches it |
|---|---|---|---|
| 01 | [`abs-diff`](examples/01-abs-diff/) | `abs_diff(5, 3) == 2` ✅ | `result ≡ specs.abs_diff a b` — underflow on `a < b` |
| 02 | [`bounds-check`](examples/02-bounds-check/) | `at(&v, 0)` ✅ | `requires { index < self.len }` — every caller must prove the index |
| 03 | [`saturating-add`](examples/03-saturating-add/) | `sat_add(10, 20) == 30` ✅ | `result ≡ specs.sat_add a b` — wrapping is not saturating |
| 04 | [`fee-calculation`](examples/04-fee-calculation/) | `fee(1000, 100) == 10` ✅ | `result ≡ (amount * bps + 5000) / 10000` — missing rounding term |
| 05 | [`clamp-bin`](examples/05-clamp-bin/) | `clamp_bin(3, 4) == 3` ✅ | `result < count` — `index == count` violates it |

Each folder contains `buggy/`, `fixed/`, `run.sh`, and a `README.md` that states the **exact proof obligation** that fails.

> 🧪 **New to Rattle?** Start with example 01, then 02. Examples 03–05 show the same failure mode in *realistic* code — money math, bounds checking, and indexing.

---

## 🏋️ Proof Gym

`proof-gym/` contains small **"make this verify"** tasks. Each starts with a contract and a body that **does not yet prove**. Your job: change the body or add a `requires` until `rattle build` succeeds.

**Rules:**

- ❌ Don't weaken `ensures`
- ❌ Don't add `--unproved`
- ✅ One PR = one task

Start with [`proof-gym/01-max/`](proof-gym/01-max/).

| Task | Concept | Difficulty |
|---|---|---|
| [`01-max`](proof-gym/01-max/) | Return value equals the larger input | 🟢 Easy |
| [`02-clamp`](proof-gym/02-clamp/) | `requires` bounds | 🟢 Easy |
| [`03-div`](proof-gym/03-div/) | Non-zero divisor obligation | 🟡 Medium |
| [`04-rev`](proof-gym/04-rev/) | Index arithmetic invariants | 🟡 Medium |
| [`05-sort`](proof-gym/05-sort/) | Postcondition over a slice | 🔴 Hard |

See [`proof-gym/README.md`](proof-gym/README.md) for the full list and grading rules.

---

## 💡 If you only read one thing

> **A green test suite is a sample. A green Rattle build is a proof over the contract.**
>
> When an LLM writes your code, you cannot read every line. **But you can read the contract.** And the compiler will not let a false contract pass.

**That's the entire thesis of this repo.** Everything else is a runnable example of it.

---

## ❓ FAQ

<details>
<summary><b>Is Rattle production-ready?</b></summary>

No. It's an experimental research preview. This repo is for **learning what contracts catch**, not for shipping production software.
</details>

<details>
<summary><b>How long does it take to run the examples?</b></summary>

Five minutes — if you use the prebuilt toolchain. Six hours if you build the compiler from source.
</details>

<details>
<summary><b>Why is the example buggy code so small?</b></summary>

Because small examples isolate the **exact proof obligation** that fails. Real bugs live in large codebases, but the failure mode — *"tests missed an input, the contract didn't"* — is identical.
</details>

<details>
<summary><b>Can I use Rattle on my own Rust project?</b></summary>

Not directly. Rattle is a distinct language with its own syntax and semantics — it isn't a drop-in verification layer for Rust. You can port functions one at a time.
</details>

<details>
<summary><b>What does "AnTT" mean?</b></summary>

Anthropic's type theory foundation for Rattle's proof system. See Anthropic's Rattle documentation for the formal details.
</details>

<details>
<summary><b>Why isn't this repo affiliated with Anthropic?</b></summary>

It's a community-built educational resource. All Rattle trademarks and assets belong to Anthropic. The author has no official relationship with Anthropic.
</details>

<details>
<summary><b>I found a bug in an example. What do I do?</b></summary>

Open an issue with the example path and the command you ran. See [CONTRIBUTING.md](CONTRIBUTING.md).
</details>

<details>
<summary><b>Can I add an example?</b></summary>

Yes! We especially want examples where a real-world bug pattern (rounding, overflow, bounds, off-by-one, integer division) passes tests but fails a proof.
</details>

---

## 🗺️ Roadmap

- [x] 5 starter examples (`abs-diff`, `bounds-check`, `saturating-add`, `fee-calculation`, `clamp-bin`)
- [x] Proof Gym v1 with 5 tasks
- [ ] 10 new examples covering real-world bug classes (overflow, panics, `Option`/`Result` misuse, concurrency contracts)
- [ ] Video walkthrough of each example
- [ ] CI job that runs every example on every PR
- [ ] `examples/06-*` — financial contract example
- [ ] Cross-reference doc: "Rust bug ↔ Rattle contract" cheatsheet
- [ ] Migrate to an official Rattle release binary once one exists

Have an idea? Open a [discussion](../../discussions) or a PR.

---

## 🌟 Show your support

If this repo helped you see what Rattle *actually* catches:

- ⭐ **Star this repo** — it helps other developers find it
- 🐦 **Share it** with a teammate who ships AI-generated code
- 🧪 **Add an example** — one PR = one proof obligation
- 💬 **Open a discussion** — talk about contracts, verification, and the future of AI-written code

<p align="center">
  <a href="https://github.com/shaonkabir8/rattle-by-example/stargazers">
    <img src="https://img.shields.io/badge/⭐%20Star%20this%20repo-give%20it%20a%20try-yellow?style=for-the-badge" alt="Star this repo">
  </a>
</p>

---

## 🤝 Contributing

Ways to help — pick one and open a PR:

- **Add an example** — a function where tests pass but the proof fails, plus the fix
- **Solve a Proof Gym task** — change the body or add a `requires`
- **Improve an explainer** — make the proof obligation clearer
- **Fix a typo or link** — low-effort, high-impact

**Before you open a PR:**

1. Run `./run.sh` in any new example folder — it should demonstrate *both* the failing and fixed states
2. Keep examples **tiny** — one function, one failure mode, one fix
3. Update the table in [The examples](#-the-examples) if you add a folder

See [CONTRIBUTING.md](CONTRIBUTING.md) for the full checklist.

---

## 👥 Contributors

Thanks to everyone who has added examples, fixed links, and made the proof obligations clearer.

<a href="https://github.com/shaonkabir8/rattle-by-example/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=shaonkabir8/rattle-by-example" alt="Contributors">
</a>

Want to see your name here? Add an example — one PR is enough.

---

## 📈 Star history

<p align="center">
  <a href="https://star-history.com/#shaonkabir8/rattle-by-example&Date">
    <img src="https://api.star-history.com/svg?repos=shaonkabir8/rattle-by-example&type=Date" alt="Star History Chart" width="600">
  </a>
</p>

---

## 🔗 Related projects

- **[anthropics/rattle](https://github.com/anthropics/rattle)** — The language itself. Read the official README first.
- **[Rattle documentation](https://github.com/anthropics/rattle/tree/main/docs)** — Language reference and proof system internals.
- **[rattleup](https://github.com/mikamika06/rattleup)** — Community prebuilt toolchain used by the quickstart.
- **[AnTT](https://github.com/anthropics/rattle/tree/main/antt)** — The type theory foundation behind Rattle's proofs.

---

## 📝 Disclaimer

Rattle's proofs stop at a **tested, not proved, model of x86 and Linux**. The frontend is trusted. AnTT is unverified. Parts of the compilation pipeline remain trusted rather than formally verified. This repository is for **learning what contracts catch** — not for shipping production software.

This repo is **not affiliated with, endorsed by, or supported by Anthropic**. Rattle is an experimental research preview with **no security audit** and **no production support**. Pin the Rattle commit you test against.

---

## 📄 License

Apache-2.0. See [LICENSE](LICENSE).

---

<p align="center">
  <b>Tests pass. The proof doesn't.</b><br>
  <i>That's the point. ⭐ Star the repo and go break your own tests.</i>
</p>
