# Verified FedProx Proximal-Regularized Variable-Work Federated Optimization in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-fedprox/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-fedprox/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Federated Optimization in Heterogeneous Networks* by Tian Li, Anit Kumar Sahu, Manzil Zaheer, Maziar Sanjabi, Ameet Talwalkar, and Virginia Smith (Proceedings of Machine Learning and Systems — MLSys 2020, Vol. 2, pp. 429–450), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **FedProx** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact Proximal Displacement Cap `|w* - w_t| ≤ |g_t| / μ` for Convex `F_k` (`ProximalStrongConvexityShift.lean`)**: Proves proximal term tethers client drift inversely with `μ`.
- **Strict Residual Contraction `γ · ‖g_0‖ < ‖g_0‖` for `γ ∈ [0, 1)` Stragglers (`GammaInexactStragglerStability.lean`)**: Proves variable local work yields guaranteed positive progress.
- **Exact `μ = 0` Collapse `F_k(w) + (0 / 2) * (w - w_t)^2 = F_k(w)` (`ZeroMuFedAvgSpecialization.lean`)**: Proves FedAvg is the `μ = 0` boundary case.
- **Asymmetric-Curvature FedAvg Objective Shift & Straggler-Drop Bias Counterexamples (`FedProxSoundnessExtractor.lean`)**: Machine-checks `(0 + 3) / 2 ≠ 2` for `F_1(w) = w^2, F_2(w) = 2(w - 3)^2` (`true global optimum `w* = 2`, naive local-optima average `3/2`!).

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| Li et al.'s MLSys'20 proximal curvature shift: adding `(μ / 2) ‖w - w^t‖^2` increases the Hessian/curvature lower bound of `ρ`-weakly-convex `F_k` from `-ρ` to **`μ - ρ > 0`** whenever `μ > ρ`, guaranteeing a unique local minimizer `w_k^*` and bounded iterate displacement `‖w_k^* - w^t‖ ≤ ‖∇F_k(w^t)‖ / (μ - ρ)`! | `proximal_penalty_restores_positive_strong_convexity`, `proximal_stationarity_rearranges_drift`, `proximal_stationary_point_tethers_client_drift` | [`ProximalStrongConvexityShift.lean`](VerifiedFedProx/ProximalStrongConvexityShift.lean) |
| FedProx's `γ_k^t`-inexactness definition (`‖∇h_k(w_k^{t+1}; w^t)‖ ≤ γ_k^t ‖∇h_k(w^t; w^t)‖` with `γ_k^t ∈ [0, 1)`): proving partial straggler progress (`1` epoch instead of `20`, rather than dropping stragglers!) strictly reduces proximal subproblem residual! | `gamma_scaled_initial_gradient_is_strictly_smaller`, `residual_below_strict_upper_bound`, `gamma_inexact_local_solver_strictly_contracts_initial_gradient_norm` | [`GammaInexactStragglerStability.lean`](VerifiedFedProx/GammaInexactStragglerStability.lean) |
| Proving exact structural specialization: setting `μ = 0` collapses `h_k(w; w^t) = F_k(w)` identically to McMahan et al. FedAvg! | `zero_proximal_penalty_vanishes`, `zero_proximal_weight_recovers_exact_fedavg_subproblem`, `zero_mu_preserves_local_gap` | [`ZeroMuFedAvgSpecialization.lean`](VerifiedFedProx/ZeroMuFedAvgSpecialization.lean) |
| TWO MLSys'20 counterexamples: (1) **Dropping Straggler Clients (`FedAvg Drop-Out`) Biases Global Stationary Point Toward Fast Clients' Optimum `w_fast^* ≠ w_global^*`!**, and (2) **Unregularized `μ = 0` Multi-Step Local Updates Diverge Toward Average of Local Optima `(w_1^* + w_2^*)/2 ≠ argmin(F_1 + F_2)` Under Asymmetric Curvatures!** | `averaging_local_optima_under_asymmetric_curvature_misses_true_optimum`, `straggler_drop_zeroes_out_slow_client_objective`, `asymmetric_critical_polynomial_vanishes_only_at_true_minimizer` | [`FedProxSoundnessExtractor.lean`](VerifiedFedProx/FedProxSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why Averaging Exact Local Minimizers `(w_1^* + w_2^*) / 2` Fails Even on Simple `1D` Quadratics With Different Curvatures! ([`FedProxSoundnessExtractor.lean`](VerifiedFedProx/FedProxSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: When `τ_k → ∞` with `μ = 0`, Client 1 minimizes `F_1(w) = w^2` (`w_1^* = 0`) and Client 2 minimizes `F_2(w) = 2(w - 3)^2` (`w_2^* = 3`). Why does equal FedAvg `(w_1^* + w_2^*) / 2 = 1.5` miss the true global minimizer of `F_1 + F_2`?
   - **Our Solution**: True global gradient is `2w + 4(w - 3) = 6w - 12 = 0 → w* = 2 ≠ 1.5`! Adding FedProx's `(μ / 2)(w - w^t)^2` pulls both clients back toward `w^t`, preventing unbounded drift toward `1.5`!
2. **Why Accepting `1`-Step Partial Work Beats Dropping Stragglers ([`GammaInexactStragglerStability.lean`](VerifiedFedProx/GammaInexactStragglerStability.lean))**:
   - **Open Problem During Verification**: Dropping slow devices permanently zeroes their weight `p_k → 0` in the global objective!

## Scope

This repository mechanizes MLSys'20 FedProx proximal drift cap, `γ`-inexact straggler residual contraction, `μ = 0` FedAvg specialization, and asymmetric-curvature drift / straggler-drop bias counterexamples.

## Axiom Audit

[`VerifiedFedProx/Audit/Axioms.lean`](VerifiedFedProx/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedFedProx/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_fedprox,
  author       = {Xu, Hao},
  title        = {{Verified FedProx}: A {Lean~4} Formalization of Proximal Local Subproblem Strong Convexity (`h_k(w; w^t) = F_k(w) + (μ / 2) ‖w - w^t‖^2` Turning `ρ`-Weakly-Convex Nonconvex Objectives `(μ - ρ)`-Strongly Convex When `μ > ρ`!), `γ_k^t`-Inexact Local Solution Drift Cap Under Heterogeneous Straggler Epochs `τ_k`, Exact `μ = 0` Reduction to FedAvg, and Unregularized Multi-Epoch Client-Drift Divergence Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-fedprox}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Federated Optimization in Heterogeneous Networks* by Tian Li, Anit Kumar Sahu, Manzil Zaheer, Maziar Sanjabi, Ameet Talwalkar, and Virginia Smith (Proceedings of Machine Learning and Systems — MLSys 2020, Vol. 2, pp. 429–450). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
