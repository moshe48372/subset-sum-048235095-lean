Un-rounding of Harsha Matta's Lean Verified 0.48235089. This is not new mathematics: Matta's proof internally establishes r3AC = 0.4823508895, below the declared 0.48235089. This fork changes only the final declared constant to 0.4823508896. Full credit: Harsha Matta, building on Yilin Liu (Exact Subset Sum Counting, 17 Dec 2026), XYSkywalker, and the lineage credited upstream. Submitter: Moshe Barak (moshe48372), with AI assistance (Muse). If the board prefers the tighter constant be submitted by Matta himself, we are happy to withdraw in his favour.

# Subset Sum in time O(2^(0.4823508896 n)), in Lean

A Lean 4 proof of

```lean
theorem Race.bound : BigOSpeedrun.SubsetSum.SolvedInTime ((4823508896 : Rat) / 10000000000)
```

for the Subset Sum board of [bigospeedrun.com](https://bigospeedrun.com/subset-sum):
a randomized word-RAM program that runs in time `O(2^((4823508896/10000000000) n)) = O(2^(0.4823508896 n))`
on every random outcome and answers correctly with probability at least `2/3`, strictly
surpassing the `0.48236` (`12059/25000`) bound.

- `Submission/Statement.lean` is the trusted statement, copied unchanged from
  `challenges/subset-sum/Statement.lean` of `bigospeedrun/verifier`
  (`SHA-256: 80bc6d282676fc056a220968a727ab983b8c5a280cb0d9f24561bb3c90867517`).
- `#print axioms Race.bound` reports only `[propext, Classical.choice, Quot.sound]`,
  with zero `sorry`, zero `admit`, and zero `native_decide`.
- Lean `leanprover/lean4:v4.34.1`, Mathlib `d13f23b`. Check with `lake build Submission`.

## Mathematical & Formalization Architecture

Building on Yilin Liu (icekylinx), «Exact Subset Sum Counting» (17 December 2026, §§2–5),
«Subset Sum in Time O(2^0.49n)» (OpenAI, 4 October 2026), and XYSkywalker's `0.48236`
(`12059/25000`) formalization, this submission replaces the discrete-regime symmetric join
with a **zero-regime, zero-kink `dp`-balanced asymmetric `(j₁ ≠ j₂, m₁)` Oriented-Join
Alias Finder** at `μ = 1/3` paired with the **Harmonic Sketch Estimator** to push
worst-case Subset Sum strictly below `0.48236` down to `0.4823508896`:

1. **Pillar A — Harmonic Sketch Estimator (`Harmonic/*` + `HL/Hs*`)**: degree-truncated
   harmonic sketch over dyadic magnitude classes (`F_hs n = ⌊11n/5⌋`, `Lm = ⌊0.4823508895 n⌋`,
   `TRec = 3n`), Taylor-windowed 1D radix-2 Cooley-Tukey NUFFT bucket evaluation (`HL/HsFft`),
   and multi-shift phase recovery (`HL/HsRec`, `HL/HsTop`) on random arithmetic progressions
   at separate power-of-2 phase modulus `Q = 2^(4(⌊log₂ n⌋ + 1))`, certified at
   `α = 3229/10000`, `η = 0.523223092` (`Harmonic.Cert`, `CSS = 10^15, N = 160`) with worst-case step count `poly(n) · 2^(0.4823508895 n)`.
2. **Pillar B — Zero-Regime Asymmetric `dp`-Balanced Oriented-Join Alias Finder (`Liu5/*` + `HL/Liu5*`)**:
   uses exact block size `m = ⌊n / 3⌋` (`f = n - 3m ∈ {0, 1, 2}`, `e₁ = 0`) and computes the
   asymmetric split `(j₁ ≠ j₂, m₁)` directly from `dp = |m - 2k| / (2m)` via a single smooth
   rule (`S = 0.016721939 m + d²/m`, `dj = 0.3961 · d / 2`, zero `RegCert` / regime picker,
   zero `min` kink). Global strict concavity of both Left and Right rate curves on `[0, 0.14]`
   is proved via exact degree-5 Bernstein positivity certificates (`rateL_le_target`,
   `rateR_le_target`), with exact `k ↔ m - k` symmetry for the Right retained list. Runs a
   single compact word-RAM stage `l5StageC` with `L₀ = ⌊0.523223092 n⌋ + 1`,
   `capR3 n = 2^(⌊0.482350889 n⌋ + 1)`, deterministic high-deficiency block-MITM fallback
   (`HL/Liu5Mitm`, rate `0.48200 < 0.4823508896`), and exact factored checksum verdict
   (`HL/Liu5Dec`) bridged to Pillar A at phase modulus `Q`.
3. **Self-contained word-RAM assembly (`Numbers/R3Par`, `HL/R3Ini`, `HL/R3Top`,
   `Assembly/R3Err`, `Assembly/R3Final`, `HL/DpC`, `HL/Dp2`)**: splits inputs at
   `12 n ≤ 25 · x.bits` (exact 0/1-knapsack DP at `0.48 n < 0.4823508896 n` for small inputs;
   word length `w ≥ 5.92 n + 7` for the main branch), proves bit-exact compilation of
   `r3MainS` to `r3FullRun`, total error `≤ 1/3`, and worst-case step count
   `O(2^((4823508896/10000000000) n))`.

## Credit

Derived from XYSkywalker's `0.48236` (`12059/25000`) Lean 4 formalization at
`xyskywalker/subset-sum-048236-lean` (commit `4b23e9346389480994deec91085268b79ef43503`),
which in turn builds on the `0.4941` Lean 4 formalization at `pompompur-in/subset-sum-lean`
(commit `392d1a0`) by 4latte and Chiikabu Labs, assisted by Claude Duet by Anthropic,
the `0.49995` formalization (4latte and Chiikabu Labs), and emre9690's sharper time
analysis (`0.49990477`).

Builds on Yilin Liu (icekylinx), «Exact Subset Sum Counting» (17 December 2026, §§2–5),
and «Subset Sum in Time O(2^0.49n)» (OpenAI, 4 October 2026).

`Submission/Statement.lean` is Copyright (c) 2026 fringewidth, released under Apache-2.0
as part of `bigospeedrun/verifier`.

## Layout

- `Submission.lean`: exports `Race.bound`.
- `Submission/Statement.lean`: unchanged trusted statement.
- `Submission/Fast/Main.lean`: main theorem `solved`.
- `Submission/Fast/Harmonic/*` and `Submission/Fast/HL/Hs*.lean`:
  pure-math and word-RAM formalization of the Harmonic Sketch Estimator,
  Pillar A and `r₀` rational certificates, Taylor NUFFT, and multi-shift phase recovery.
- `Submission/Fast/Liu5/*` and `Submission/Fast/HL/Liu5*.lean`:
  pure-math and word-RAM formalization of the zero-regime asymmetric `dp`-balanced Liu §5
  oriented-join alias enumeration, deterministic high-deficiency block-MITM, and factored checksum verdict.
- `Submission/Fast/Numbers/R3Par.lean`, `Submission/Fast/HL/{R3Ini,R3Top,DpC,Dp2}.lean`,
  and `Submission/Fast/Assembly/{R3Err,R3Final}.lean`:
  asymptotic rates, total error bound `≤ 1/3`, and final dispatcher assembly.
