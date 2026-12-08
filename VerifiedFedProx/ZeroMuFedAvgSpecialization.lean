import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring

namespace VerifiedFedProx.ZeroMuFedAvgSpecialization

/-- The FedProx proximal penalty is identically zero when the weight is `μ = 0`. -/
lemma zero_proximal_penalty_vanishes (w w_t : ℝ) :
    ((0 : ℝ) / 2) * (w - w_t) ^ 2 = 0 := by
  ring

/-- With proximal weight `μ = 0`, the FedProx local objective
`F_k(w) + (μ / 2) (w − w_t)²` collapses exactly to the FedAvg subproblem `F_k`. -/
theorem zero_proximal_weight_recovers_exact_fedavg_subproblem
    (Fk w w_t : ℝ) :
    Fk + ((0 : ℝ) / 2) * (w - w_t) ^ 2 = Fk := by
  ring

/-- A zero proximal weight leaves the gap between two local losses unchanged. -/
lemma zero_mu_preserves_local_gap (Fk Fk' w w_t : ℝ) :
    (Fk + ((0 : ℝ) / 2) * (w - w_t) ^ 2) -
        (Fk' + ((0 : ℝ) / 2) * (w - w_t) ^ 2) =
      Fk - Fk' := by
  ring

end VerifiedFedProx.ZeroMuFedAvgSpecialization
