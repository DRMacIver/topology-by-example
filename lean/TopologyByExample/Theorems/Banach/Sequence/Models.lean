/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Classification
public import TopologyByExample.Theorems.Banach.General.Products

/-!
# Topological models for c₀ and ℓ∞

Null families indexed by I have the same homeomorphism type as
square-summable families indexed by I. For bounded families on an
infinite set the Hilbert model is instead indexed by its power set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinal Cardinals
open scoped ENNReal ZeroAtInfty lp

universe u v w z

variable {I : Type u} {J : Type v} {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- The power-set test when only one side has the supremum norm. -/
theorem real_lInfty_homeomorph_lp_iff [Infinite I] [Infinite J] (hp : p ≠ ∞) :
    Nonempty (ℓ^∞(I, ℝ) ≃ₜ ℓ^p(J, ℝ)) ↔ Nonempty (Set I ≃ J) := by
  have h : ¬ Finite I := not_finite_iff_infinite.mpr inferInstance
  simp only [real_lp_homeomorph_iff, h, false_and, false_or, ‹Infinite I›,
    ‹Infinite J›, true_and, ite_true, ite_eq_right hp, ← Cardinal.mk_set, lift_mk_eq']

/-- A Hilbert model for ℓ∞ of arbitrary infinite index. -/
theorem real_lInfty_homeomorph_hilbert (I : Type u) [Infinite I] :
    Nonempty (ℓ^∞(I, ℝ) ≃ₜ ℓ²(Set I, ℝ)) :=
  (real_lInfty_homeomorph_lp_iff (by norm_num : (2 : ℝ≥0∞) ≠ ∞)).mpr ⟨Equiv.refl _⟩

variable [TopologicalSpace I] [DiscreteTopology I]

/-- Null families and finite-exponent sums have the same index test. -/
theorem real_c0_homeomorph_lp_iff (hp : p ≠ ∞) :
    Nonempty (C₀(I, ℝ) ≃ₜ ℓ^p(J, ℝ)) ↔ Nonempty (I ≃ J) := by
  let e : ℓ¹(I, ℝ) ≃ₜ C₀(I, ℝ) := massHomeomorph
  rw [nonempty_homeomorph_congr e.symm (Homeomorph.refl _)]
  exact real_lp_homeomorph_iff_equiv ENNReal.one_ne_top hp

/-- Real c₀ spaces are homeomorphic exactly when the index sets match. -/
theorem real_c0_homeomorph_iff_equiv [TopologicalSpace J] [DiscreteTopology J] :
    Nonempty (C₀(I, ℝ) ≃ₜ C₀(J, ℝ)) ↔ Nonempty (I ≃ J) := by
  let e : ℓ¹(J, ℝ) ≃ₜ C₀(J, ℝ) := massHomeomorph
  rw [nonempty_homeomorph_congr (Homeomorph.refl _) e.symm]
  exact real_c0_homeomorph_lp_iff ENNReal.one_ne_top

/-- ℓ∞ on an infinite set has no embedding into the c₀ space on the
same set. -/
theorem not_isEmbedding_lInfty_c0 [Infinite I] (f : ℓ^∞(I, ℝ) → C₀(I, ℝ)) : ¬ IsEmbedding f := by
  intro hf
  have h := lift_density_le_of_isEmbedding hf
  have he := (density_eq_aleph0_iff.mpr (inferInstance : SeparableSpace ℝ))
  rw [lift_id, lift_id, density_lInfty_of_separable, density_c0, he, lift_uzero,
    lift_aleph0, max_eq_left (aleph0_le_mk I)] at h
  exact (cantor #I).not_ge h

end TopologyByExample.Banach
