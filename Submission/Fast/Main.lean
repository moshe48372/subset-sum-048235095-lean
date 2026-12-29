import Submission.Fast.Assembly.R3Final

/-! # `SolvedInTime (4823508896 / 10000000000)` (`= 0.4823508896`)

Top-level wiring of the `LM08-R5` Subset Sum solver:
- Large inputs (`12 * n ≤ 25 * x.bits`): Harmonic Sketch Estimator (`Harmonic/*`, `HL/Hs*`)
  paired with our zero-regime, zero-kink `dp`-balanced asymmetric `(j₁ ≠ j₂, m₁)` Liu §5
  Oriented-Join Alias Finder (`Liu5/*`, `HL/Liu5*`, `μ = 1/3`, `m = n / 3`, `e₁ = 0`),
  plus deterministic exact high-deficiency block-MITM (`HL/Liu5Mitm`).
- Small inputs (`25 * x.bits < 12 * n`): exact 0/1-knapsack dynamic programming (`HL/DkC`). -/

theorem solved : BigOSpeedrun.SubsetSum.SolvedInTime ((4823508896 : Rat) / 10000000000) :=
  SS.Fast.Impl.HL.r3_solved

#print axioms solved
