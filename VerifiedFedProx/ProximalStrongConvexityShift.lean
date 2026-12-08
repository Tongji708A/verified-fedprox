import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

namespace VerifiedFedProx.ProximalStrongConvexityShift

/-- A proximal coefficient strictly larger than the negative-curvature bound
restores a positive strong-convexity modulus `mu - rho`. -/
theorem proximal_penalty_restores_positive_strong_convexity
    (mu rho : ℝ) (h : rho < mu) : 0 < mu - rho := by
  linarith

/-- Stationarity rearranges to a linear tether `μ (w⋆ − wₜ) = −g⋆`. -/
lemma proximal_stationarity_rearranges_drift
    (g_star w_star w_t mu : ℝ)
    (h : g_star + mu * (w_star - w_t) = 0) :
    mu * (w_star - w_t) = -g_star := by
  linarith

/-- A proximal stationary point `g⋆ + μ (w⋆ − wₜ) = 0` tethers client drift
to `w⋆ − wₜ = −g⋆ / μ`. -/
theorem proximal_stationary_point_tethers_client_drift
    (g_star w_star w_t mu : ℝ)
    (h : g_star + mu * (w_star - w_t) = 0)
    (hmu : 0 < mu) :
    w_star - w_t = -g_star / mu := by
  have hdrift : mu * (w_star - w_t) = -g_star :=
    proximal_stationarity_rearranges_drift g_star w_star w_t mu h
  have hmu_ne : mu ≠ 0 := ne_of_gt hmu
  field_simp [hmu_ne]
  linarith [hdrift]

end VerifiedFedProx.ProximalStrongConvexityShift
