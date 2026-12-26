/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.OpenSplitting
public import TopologyByExample.Theorems.Banach.SeparableHull
public import TopologyByExample.Theorems.Banach.Powers

/-!
# Absorption and compact extension without separability

Every infinite-dimensional Banach space splits topologically over a
closed separable subspace of infinite dimension. One can arrange for
this subspace to contain any two prescribed compacta. An ambient
homeomorphism on the separable factor then works independently in all
fibres of the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- An arbitrary infinite-dimensional Banach space absorbs every
separable Fréchet space as a Cartesian factor. -/
theorem homeomorph_prod_separable {F : Type*} [AddCommGroup F] [Module ℝ F]
    [TopologicalSpace F] [IsTopologicalAddGroup F] [ContinuousSMul ℝ F]
    [LocallyConvexSpace ℝ F] [SeparableSpace F] [IsCompletelyMetrizableSpace F]
    (hi : ¬ FiniteDimensional ℝ E) : Nonempty ((E × F) ≃ₜ E) := by
  obtain ⟨S, hc, hs, -, hS⟩ :=
    exists_separable_closed_subspace hi (A := ∅) (countable_empty.isSeparable)
  obtain ⟨e, -, -⟩ := exists_submoduleProdHomeomorph S
  obtain ⟨a⟩ := homeomorph_prod (F := F) hS
  let d := (Homeomorph.prodComm F S).trans a
  exact ⟨(Homeomorph.prodComm E F).trans (((Homeomorph.refl F).prodCongr e).trans
    ((Homeomorph.prodAssoc F S (E ⧸ S)).symm.trans
      ((d.prodCongr (Homeomorph.refl _)).trans e.symm)))⟩

/-- Any two embeddings of a compact space into an infinite-dimensional
Banach space are related by a homeomorphism of the Banach space. -/
theorem banach_matching (hi : ¬ FiniteDimensional ℝ E)
    {K : Type*} [TopologicalSpace K] [CompactSpace K]
    {f g : K → E} (hf : IsEmbedding f) (hg : IsEmbedding g) :
    ∃ H : E ≃ₜ E, ∀ k, H (f k) = g k := by
  have h := (isCompact_range hf.continuous).union (isCompact_range hg.continuous)
  obtain ⟨S, hc, hs, hsub, hS⟩ := exists_separable_closed_subspace hi h.isSeparable
  have h₁ (k : K) : f k ∈ S := hsub (.inl (mem_range_self k))
  have h₂ (k : K) : g k ∈ S := hsub (.inr (mem_range_self k))
  obtain ⟨e, -, he⟩ := exists_submoduleProdHomeomorph S
  obtain ⟨u, hu⟩ := andersonKadec_matching hS hS
    (hf.codRestrict (S : Set E) h₁) (hg.codRestrict (S : Set E) h₂)
  refine ⟨(e.trans (u.prodCongr (Homeomorph.refl _))).trans e.symm, fun k ↦ ?_⟩
  apply e.injective
  rw [Homeomorph.trans_apply, Homeomorph.apply_symm_apply, Homeomorph.trans_apply,
    show e (f k) = (⟨f k, h₁ k⟩, 0) from he ⟨_, h₁ k⟩,
    show e (g k) = (⟨g k, h₂ k⟩, 0) from he ⟨_, h₂ k⟩]
  exact Prod.ext (hu k) rfl

/-- A homeomorphism between compact subsets extends to an ambient
homeomorphism in every infinite-dimensional real Banach space. -/
theorem banach_extending (hi : ¬ FiniteDimensional ℝ E)
    {A B : Set E} (ha : IsCompact A) (u : A ≃ₜ B) :
    ∃ H : E ≃ₜ E, ∀ x : A, H x = u x := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha
  exact banach_matching hi IsEmbedding.subtypeVal (IsEmbedding.subtypeVal.comp u.isEmbedding)

end TopologyByExample.Banach
