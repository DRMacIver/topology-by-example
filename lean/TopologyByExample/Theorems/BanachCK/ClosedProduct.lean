/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Reconstruction
import TopologyByExample.Theorems.BanachCK.VectorExtension
public import TopologyByExample.Theorems.BanachCK.FiniteExtension

/-!
# A product decomposition of Banach-valued function spaces

Every closed subset of a compact Hausdorff space gives a homogeneous
product decomposition of its Banach-valued continuous functions. One
may prescribe the first projection to be restriction, or require the
product decomposition to preserve norms. At finite rank one can even
require a bi-Lipschitz decomposition, without completeness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open scoped ZeroAtInfty NNReal

namespace TopologyByExample.BanachCK

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
  {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  {A : Set K} [CompactSpace A] (hA : IsClosed A)

include hA in
/-- Homogeneous coordinates whose first projection is restriction. -/
theorem exists_homogeneous_splitRestriction [CompleteSpace E] :
    ∃ e : C(K, E) ≃ₜ C(A, E) × C₀(↥(Aᶜ), E), (∀ (r : ℝ) f, e (r • f) = r • e f) ∧
      (∀ f, (e f).1 = vectorRestrictCLM E A f) ∧
      ∀ f, ‖e.symm (f, 0)‖ = ‖f‖ := by
  obtain ⟨s, hs, hm, hn, hr⟩ := exists_homogeneous_extension E
    (continuous_subtypeVal (p := fun x ↦ x ∈ A)) Subtype.val_injective
  refine ⟨_, splitRestrictionHomeomorph_smul hA hs hr hm, splitRestrictionHomeomorph_fst hA hs hr,
    fun f ↦ ?_⟩
  have hz : extendZero hA.isOpen_compl (0 : C₀(↥(Aᶜ), E)) = 0 :=
    norm_eq_zero.mp ((norm_extendZero_compl hA _).trans norm_zero)
  rw [splitRestrictionHomeomorph_symm, hz, zero_add, hn]

/-- A homogeneous norm-preserving homeomorphism taking the first axis to
extensions and the second axis to the kernel via extension by zero. -/
theorem exists_normPreserving_reconstruction [CompleteSpace E] :
    ∃ e : (C(A, E) × C₀(↥(Aᶜ), E)) ≃ₜ C(K, E), (∀ (r : ℝ) p, e (r • p) = r • e p) ∧
      (∀ p, ‖e p‖ = ‖p‖) ∧ (∀ f, vectorRestrictCLM E A (e (f, 0)) = f) ∧
      ∀ g, e (0, g) = extendZero hA.isOpen_compl g := by
  obtain ⟨s, hs, hm, hn, hr⟩ := exists_homogeneous_extension E
    (continuous_subtypeVal (p := fun x ↦ x ∈ A)) Subtype.val_injective
  refine ⟨_, reconstruction_smul hA hs hr hm, norm_reconstruction hA hs hr hm,
    fun f ↦ ?_, reconstruction_snd hA hs hr hm⟩
  rw [reconstruction_fst hA hs hr hm hn]
  exact ContinuousMap.ext (hr f)

/-- If the closed subspace has finite rank, one can preserve both coordinate
axes in the same way by a bi-Lipschitz homeomorphism. -/
theorem exists_lipschitz_reconstruction [FiniteCantorBendixsonRankSpace A] :
    ∃ e : (C(A, E) × C₀(↥(Aᶜ), E)) ≃ₜ C(K, E), (∀ (r : ℝ) p, e (r • p) = r • e p) ∧
      (∀ p, ‖e p‖ = ‖p‖) ∧ (∀ f, vectorRestrictCLM E A (e (f, 0)) = f) ∧
      (∀ g, e (0, g) = extendZero hA.isOpen_compl g) ∧
      ∃ b d : ℝ≥0, LipschitzWith b e ∧ LipschitzWith d e.symm := by
  obtain ⟨s, ⟨_, hl⟩, hm, hn, hr⟩ := exists_homogeneous_lipschitz_extension_of_finiteRank E
    (continuous_subtypeVal (p := fun x ↦ x ∈ A)) Subtype.val_injective
  refine ⟨_, reconstruction_smul hA hl.continuous hr hm, norm_reconstruction hA hl.continuous hr hm,
    fun f ↦ ?_, reconstruction_snd hA hl.continuous hr hm, lipschitz_reconstruction hA hr hm hl⟩
  rw [reconstruction_fst hA hl.continuous hr hm hn]
  exact ContinuousMap.ext (hr f)

end TopologyByExample.BanachCK
