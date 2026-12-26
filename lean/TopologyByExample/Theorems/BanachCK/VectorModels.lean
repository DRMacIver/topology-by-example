/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.SelfC0
public import TopologyByExample.Theorems.Banach.Sequence.Homogeneity
import TopologyByExample.Theorems.Banach.Sequence.Products

/-!
# Homogeneous ℓᵖ models of spaces of continuous functions

For compact Hausdorff spaces K of finite Cantor–Bendixson rank,
C(K,E) has a homogeneous norm-preserving homeomorphism onto every
finite-exponent ℓᵖ sum of E indexed by K. When K is infinite this
also holds for nonempty finite powers and gives a homogeneous
identification of C(K,E) with its own countable ℓᵖ sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open scoped ENNReal lp ZeroAtInfty

namespace TopologyByExample

variable {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ∞)
include hp

namespace Banach.HomogeneousBiLipschitzEquivalent

/-- A homogeneous bi-Lipschitz model in a c₀ sum yields homogeneous
norm-preserving homeomorphisms onto ℓᵖ sums. -/
theorem exists_lp {E F I : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [TopologicalSpace I] [DiscreteTopology I]
    (h : HomogeneousBiLipschitzEquivalent E C₀(I, F)) :
    ∃ e : E ≃ₜ ℓ^p(I, F), (∀ (r : ℝ) x, e (r • x) = r • e x) ∧ ∀ x, ‖e x‖ = ‖x‖ := by
  obtain ⟨a, ha, hn, -⟩ := h.exists_normPreserving
  refine ⟨a.trans (lpC0 hp).symm, fun r x ↦ ?_, fun x ↦ ?_⟩
  · rw [Homeomorph.trans_apply, Homeomorph.trans_apply, ha, lpC0_symm_smul]
  rw [Homeomorph.trans_apply, norm_lpC0_symm, hn]

end Banach.HomogeneousBiLipschitzEquivalent

namespace BanachCK

variable (E K : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace K]
  [CompactSpace K] [T2Space K] [FiniteCantorBendixsonRankSpace K]

/-- The model for arbitrary K, with each point of K indexing one copy of E. -/
theorem exists_lp_of_finiteRank :
    ∃ e : C(K, E) ≃ₜ ℓ^p(WithDiscreteTopology K, E), (∀ (r : ℝ) f, e (r • f) = r • e f) ∧
      ∀ f, ‖e f‖ = ‖f‖ :=
  (homogeneous_c0_of_finiteRank E K).exists_lp hp

variable [Infinite K]

/-- All positive finite powers have the same homogeneous model. -/
theorem exists_lp_power_of_finiteRank (I : Type*) [Fintype I] [Nonempty I] :
    ∃ e : (I → C(K, E)) ≃ₜ ℓ^p(WithDiscreteTopology K, E),
      (∀ (r : ℝ) f, e (r • f) = r • e f) ∧ ∀ f, ‖e f‖ = ‖f‖ :=
  ((homogeneous_power_of_finiteRank E K I).trans (homogeneous_c0_of_finiteRank E K)).exists_lp hp

/-- Absorb an ℓᵖ sum of copies indexed by any nonempty set injecting into K. -/
theorem exists_selfLp_of_finiteRank {I : Type*} [Nonempty I] (a : I ↪ K) :
    ∃ e : C(K, E) ≃ₜ ℓ^p(I, C(K, E)), (∀ (r : ℝ) f, e (r • f) = r • e f) ∧
      ∀ f, ‖e f‖ = ‖f‖ := by
  let : TopologicalSpace I := ⊥
  have := discreteTopology_bot I
  exact (homogeneous_selfC0_of_finiteRank E K a).symm.exists_lp hp

/-- Absorb a countable ℓᵖ sum of copies. -/
theorem exists_selfLp_nat_of_finiteRank :
    ∃ e : C(K, E) ≃ₜ ℓ^p(ℕ, C(K, E)), (∀ (r : ℝ) f, e (r • f) = r • e f) ∧
      ∀ f, ‖e f‖ = ‖f‖ :=
  exists_selfLp_of_finiteRank hp E K (Infinite.natEmbedding K)

end BanachCK

end TopologyByExample
