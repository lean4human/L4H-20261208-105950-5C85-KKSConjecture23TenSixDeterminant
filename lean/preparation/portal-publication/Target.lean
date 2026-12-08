import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.Binomial

open scoped BigOperators

/-- The determinant G_{1,3,6,0}(n) in Section 10. Its lower binomial index
    is always 4j + 1, so only the nonnegative branch of (1.2) is used. -/
noncomputable def kksTenSixDet (n : ℕ) : ℝ :=
  (Matrix.of fun i j : Fin n =>
    let p := 4 * j.val + 1
    let x : ℝ := i.val
    let y : ℝ := j.val
    (2 : ℝ) ^ (i.val + 3) * Ring.choose (x + 4 * y + 6) p +
      Ring.choose (-x + 4 * y) p).det

/-- The factor indexed by i in the product on the right of (10.6). -/
noncomputable def kksTenSixFactor (i : ℝ) : ℝ :=
  (8 * (2 * i - 1) * (2 * i + 1) ^ 2 * (4 * i - 1) * (4 * i + 1) *
    Real.Gamma (6 * i + 2) * Real.Gamma ((i + 2) / 4)) /
  ((i + 1) * (i + 2) * (i + 3) * (i + 4) *
    Real.Gamma (5 * i + 2) * Real.Gamma ((5 * i + 6) / 4))

/-- Koutschan, Krattenthaler and Schlosser, Conjecture 23, equation (10.6). -/
noncomputable def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    kksTenSixDet n = ∏ k ∈ Finset.range n, kksTenSixFactor ((k : ℝ) + 1)
