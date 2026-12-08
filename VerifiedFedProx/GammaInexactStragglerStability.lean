import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace VerifiedFedProx.GammaInexactStragglerStability

/-- Scaling the initial gradient norm by `γ ∈ [0, 1)` strictly shrinks it. -/
lemma gamma_scaled_initial_gradient_is_strictly_smaller
    (gamma g0_norm : ℝ)
    (hgamma_nonneg : 0 ≤ gamma)
    (hgamma_lt_one : gamma < 1)
    (hg0_pos : 0 < g0_norm) :
    gamma * g0_norm < g0_norm := by
  have _hgamma_nonneg : 0 ≤ gamma := hgamma_nonneg
  nlinarith

/-- A quantity bounded by a strictly smaller upper bound is itself strictly smaller. -/
lemma residual_below_strict_upper_bound
    (res_norm bound target : ℝ)
    (hres : res_norm ≤ bound)
    (hbound : bound < target) :
    res_norm < target := by
  nlinarith

/-- A `γ`-inexact local solver with `γ < 1` returns a residual strictly smaller
than the initial gradient norm. -/
theorem gamma_inexact_local_solver_strictly_contracts_initial_gradient_norm
    (gamma g0_norm res_norm : ℝ)
    (hgamma_nonneg : 0 ≤ gamma)
    (hgamma_lt_one : gamma < 1)
    (hg0_pos : 0 < g0_norm)
    (hres : res_norm ≤ gamma * g0_norm) :
    res_norm < g0_norm := by
  have _hgamma_nonneg : 0 ≤ gamma := hgamma_nonneg
  nlinarith

end VerifiedFedProx.GammaInexactStragglerStability
