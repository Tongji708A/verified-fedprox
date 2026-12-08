import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum

namespace VerifiedFedProx.FedProxSoundnessExtractor

/-- Unregularized average of local optima under asymmetric curvature.

`F(w) = w^2 + 2 (w - 3)^2` has critical-point equation
`2 w + 4 (w - 3) = 0`, solved by `w = 2`.
The local minimizers are `0` and `3`; their average is `3 / 2`, which is not `2`.
-/
theorem averaging_local_optima_under_asymmetric_curvature_misses_true_optimum :
    ((0 : ℚ) + 3) / 2 = 3 / 2 ∧ (3 / 2 : ℚ) ≠ 2 ∧ 2 * (2 : ℚ) + 4 * (2 - 3) = 0 := by
  norm_num

/-- Dropping a straggler zeroes its weight in the empirical objective.

With client losses `4` and `10`, the uniform average is `7`.
A one-client update that keeps the fast client at weight `1` and the slow
client at weight `0` returns `4`, which is not that average.
-/
theorem straggler_drop_zeroes_out_slow_client_objective :
    ((1 : ℚ) * 4 + (0 : ℚ) * 10) = 4 ∧ ((4 : ℚ) + 10) / 2 = 7 ∧ (4 : ℚ) ≠ 7 := by
  norm_num

/-- Expanded stationarity `2 w + 4 (w - 3) = 6 w - 12` holds at the true minimizer `2` and fails at the averaged local optima `3 / 2`. -/
lemma asymmetric_critical_polynomial_vanishes_only_at_true_minimizer :
    6 * (2 : ℚ) - 12 = 0 ∧ 6 * ((3 : ℚ) / 2) - 12 ≠ 0 := by
  norm_num

end VerifiedFedProx.FedProxSoundnessExtractor
