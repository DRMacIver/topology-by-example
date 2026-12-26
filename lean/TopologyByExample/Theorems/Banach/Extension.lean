/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.AndersonKadec

/-!
# Extending embeddings of compacta in infinite-dimensional spaces

A pair of embeddings of the same compact space into two copies of the
countable power of the line can be matched by an ambient homeomorphism.
This gives a relative form of the Anderson–Kadec theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

open Unknot

variable {X Y K : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace K] [CompactSpace K]

/-- In complements of absorbing boundaries, the ambient homeomorphism
can be required to match two given copies of a compact space. -/
theorem match_embeddings {A B : Set Cube} (ha : IsAbsorbingBoundary A)
    (hb : IsAbsorbingBoundary B) (e : X ≃ₜ ↥(Aᶜ)) (d : Y ≃ₜ ↥(Bᶜ))
    {f : K → X} {g : K → Y} (hf : IsEmbedding f) (hg : IsEmbedding g) :
    ∃ H : X ≃ₜ Y, ∀ k, H (f k) = g k := by
  let a := fun k ↦ (e (f k)).val
  let b := fun k ↦ (d (g k)).val
  have hi : IsEmbedding a := IsEmbedding.subtypeVal.comp (e.isEmbedding.comp hf)
  have hj : IsEmbedding b := IsEmbedding.subtypeVal.comp (d.isEmbedding.comp hg)
  let u := hi.toHomeomorph.symm.trans hj.toHomeomorph
  obtain ⟨H, hm, he⟩ := match_boundaries_extending ha hb
    (isCompact_range hi.continuous) (isCompact_range hj.continuous)
    (range_subset_iff.mpr fun k ↦ (e (f k)).property)
    (range_subset_iff.mpr fun k ↦ (d (g k)).property) u
  have hr (x : Cube) : x ∈ Aᶜ ↔ H x ∈ Bᶜ := by
    rw [mem_compl_iff, mem_compl_iff, ← hm, H.injective.mem_set_image]
  refine ⟨(e.trans (H.subtype hr)).trans d.symm, fun k ↦ ?_⟩
  apply d.injective
  rw [Homeomorph.trans_apply, Homeomorph.apply_symm_apply]
  apply Subtype.ext
  have h := he (hi.toHomeomorph k)
  rw [show u (hi.toHomeomorph k) = hj.toHomeomorph k from by simp [u]] at h
  exact h

/-- A compact embedding into a copy of the countable power of the line is
unique up to an ambient homeomorphism. -/
theorem match_embeddings_realPower (e : X ≃ₜ (ℕ → ℝ)) (d : Y ≃ₜ (ℕ → ℝ))
    {f : K → X} {g : K → Y} (hf : IsEmbedding f) (hg : IsEmbedding g) :
    ∃ H : X ≃ₜ Y, ∀ k, H (f k) = g k :=
  match_embeddings isAbsorbingBoundary_pseudoBoundary isAbsorbingBoundary_pseudoBoundary
    (e.trans pseudoInteriorReal.symm) (d.trans pseudoInteriorReal.symm) hf hg

/-- Extension of a homeomorphism between compact subsets of two copies
of the countable power of the line. Only the first set needs an explicit
compactness hypothesis. -/
theorem extend_compact_realPower (e : X ≃ₜ (ℕ → ℝ)) (d : Y ≃ₜ (ℕ → ℝ))
    {A : Set X} {B : Set Y} (ha : IsCompact A) (u : A ≃ₜ B) :
    ∃ H : X ≃ₜ Y, ∀ x : A, H x = u x := by
  let : CompactSpace A := isCompact_iff_compactSpace.mp ha
  exact match_embeddings_realPower e d IsEmbedding.subtypeVal
    (IsEmbedding.subtypeVal.comp u.isEmbedding)

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E]
  [CompleteSpace E] [NormedAddCommGroup F] [NormedSpace ℝ F] [SeparableSpace F] [CompleteSpace F]

/-- Relative Anderson–Kadec theorem for two compact embeddings. -/
theorem andersonKadec_matching (hi : ¬ FiniteDimensional ℝ E) (hj : ¬ FiniteDimensional ℝ F)
    {f : K → E} {g : K → F} (hf : IsEmbedding f) (hg : IsEmbedding g) :
    ∃ H : E ≃ₜ F, ∀ k, H (f k) = g k :=
  match_embeddings_realPower (homeomorph_realPower hi).some (homeomorph_realPower hj).some hf hg

/-- Every homeomorphism between compact subsets of separable infinite-dimensional
real Banach spaces extends to a homeomorphism of the spaces. -/
theorem andersonKadec_extending (hi : ¬ FiniteDimensional ℝ E) (hj : ¬ FiniteDimensional ℝ F)
    {A : Set E} {B : Set F} (ha : IsCompact A) (u : A ≃ₜ B) :
    ∃ H : E ≃ₜ F, ∀ x : A, H x = u x :=
  extend_compact_realPower (homeomorph_realPower hi).some (homeomorph_realPower hj).some ha u

end TopologyByExample.Banach
