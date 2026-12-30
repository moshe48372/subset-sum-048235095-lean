import Submission.Statement
import Submission.Fast.Main

/-!
Subset Sum in time `O(2^((4823508896/10000000000) n)) = O(2^(0.4823508896 n))` on the bigospeedrun.com
word-RAM model, strictly surpassing the `0.48236` (`12059/25000`) bound via a zero-regime,
zero-kink `dp`-balanced asymmetric `(j₁ ≠ j₂, m₁)` Oriented-Join Alias Finder at `μ = 1/3`
paired with the Harmonic Sketch Estimator.

# Mathematical & Formalization Architecture
Building on «Subset Sum in Time O(2^0.49n)» (OpenAI, 4 October 2026), Yilin Liu
(icekylinx), «Exact Subset Sum Counting» (17 December 2026, §§2–5), and the Lean 4
word-RAM formalization lineage (`0.49995` by 4latte and Chiikabu Labs, assisted by
Claude Duet by Anthropic; `0.49990477` by emre9690; `0.4941` at
`pompompur-in/subset-sum-lean` commit `392d1a0`; and `0.48236` at
`xyskywalker/subset-sum-048236-lean` commit `4b23e9346389480994deec91085268b79ef43503`
by XYSkywalker), we replace the discrete-regime symmetric join with a single zero-regime
`dp`-balanced asymmetric `(j₁ ≠ j₂, m₁)` Liu §5 join at `μ = 1/3` (`m = n / 3`, `e₁ = 0`)
and tighten the Pillar A/B numerical gaps to push the bound from `0.48236` down to `0.4823508896`:

1. **Pillar A — Harmonic Sketch Estimator (`Harmonic/*`, `HL/HsMath`, `HL/HsRec`,
   `HL/HsSketch`, `HL/HsFft`, `HL/HsTop`)**: degree-truncated harmonic sketch over dyadic
   magnitude classes, Taylor-windowed 1D radix-2 Cooley-Tukey NUFFT bucket evaluation, and
   multi-shift phase recovery on random arithmetic progressions at separate phase modulus
   `Q = 2^(4(⌊log₂ n⌋+1))`, certified at `α = 3229/10000`, `η = 0.523223092` and worst-case step count
   `poly(n) · 2^(0.4823508895 n)`.
2. **Pillar B — Zero-Regime Asymmetric `dp`-Balanced Oriented-Join Alias Finder (`Liu5/*`, `HL/Liu5*`)**:
   sets `m = ⌊n / 3⌋` (`f = n - 3 m ∈ {0, 1, 2}`, `e₁ = 0`) and computes the exact continuous
   asymmetric split `(j₁ ≠ j₂, m₁)` directly from `dp = |m - 2k| / (2m)` using a single smooth
   rule (`S = 0.016721939 m + d²/m`, `dj = 0.3961 · d / 2`, zero `RegCert` / regime picker,
   zero `min` kink). Global strict concavity of both Left and Right rate curves on `[0, 0.14]`
   is proved via exact degree-5 Bernstein positivity certificates (`rateL_le_target`,
   `rateR_le_target`) with exact `k ↔ m - k` symmetry for the Right retained list. Runs a
   single compact word-RAM stage `l5StageC` with `L₀ = ⌊0.523223092 n⌋ + 1`,
   `cap = 2^(⌊0.482350889 n⌋ + 1)`, deterministic high-deficiency block-MITM fallback
   (`HL/Liu5Mitm`), and exact factored checksum verdict (`HL/Liu5Dec`) at phase modulus `Q`.
3. **Self-contained word-RAM assembly (`Numbers/R3Par`, `HL/R3Ini`, `HL/R3Top`,
   `Assembly/R3Err`, `Assembly/R3Final`, `HL/DpC`, `HL/Dp2`)**: proves bit-exact compilation
   of `r3MainS` to `r3FullRun`, total error `≤ 1/3`, and worst-case step count
   `O(2^((4823508896/10000000000) n))` using only standard Lean axioms
   `[propext, Classical.choice, Quot.sound]`.

Un-rounding of Harsha Matta's Lean Verified 0.48235089. This is not new mathematics: Matta's proof internally establishes r3AC = 0.4823508895, below the declared 0.48235089. This fork changes only the final declared constant to 0.4823508896. Full credit: Harsha Matta, building on Yilin Liu (Exact Subset Sum Counting, 17 Dec 2026), XYSkywalker, and the lineage credited upstream. Submitter: Moshe Barak (moshe48372), with AI assistance (Muse). If the board prefers the tighter constant be submitted by Matta himself, we are happy to withdraw in his favour.  # Upstream Attribution
- Trusted statement `Submission/Statement.lean`: copied unchanged from
  `bigospeedrun/verifier` (`challenges/subset-sum/Statement.lean`,
  Copyright (c) 2026 fringewidth, Apache-2.0).
- Word-RAM formalization base: derived from `xyskywalker/subset-sum-048236-lean`
  (commit `4b23e9346389480994deec91085268b79ef43503`, `0.48236` by XYSkywalker),
  which builds on `pompompur-in/subset-sum-lean` (commit `392d1a0`, by 4latte and
  Chiikabu Labs, with emre9690's time analysis).
-/

theorem Race.bound : BigOSpeedrun.SubsetSum.SolvedInTime ((150734653 : Rat) / 312500000) := by
  have h : ((150734653 : Rat) / 312500000) = ((4823508896 : Rat) / 10000000000) := by
    norm_num
  rw [h]
  exact solved

#print axioms Race.bound
