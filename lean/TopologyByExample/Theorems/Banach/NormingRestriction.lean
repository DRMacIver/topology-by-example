/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.CountableCoordinates
public import TopologyByExample.Theorems.Banach.NormingFamilies
import TopologyByExample.Theorems.Banach.Operators.Transpose
import Mathlib.Analysis.Normed.Operator.Banach

/-!
# Embeddings into c₀ of spaces with countable norming families

An embedding of a space with a countable norming family in a vector-valued
c₀ remains an embedding after restricting to a suitable countable set of
coordinates. Extend the norming functionals along the embedding with a
common bound and retain their supports.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace Function NormedSpace Set
open scoped ZeroAtInfty NNReal

namespace TopologyByExample.Banach

open BanachCK.C0

variable {I E F : Type*} [TopologicalSpace I] [DiscreteTopology I]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Every linear embedding into c₀ of a space with a countable norming
family stays an embedding after a countable coordinate restriction. -/
theorem HasCountableNormingFamily.exists_countable_restriction
    (h : HasCountableNormingFamily F) {T : F →L[ℝ] C₀(I, E)} (ht : IsEmbedding T) :
    ∃ D : Set I, D.Countable ∧ IsEmbedding ((restrictCoordinates D).comp T) := by
  obtain ⟨A, ha, hp⟩ := h
  have : Countable A := ha.to_subtype
  obtain ⟨C, hC, hq⟩ := (transpose T).exists_preimage_norm_le
    (surjective_transpose_of_isEmbedding ht)
  choose q he hb using fun a : A ↦ hq a.val
  obtain ⟨D, hd, hs⟩ := exists_countable_restriction_functionals q
  let S := (restrictCoordinates D).comp T
  have hl (x : F) : ‖x‖ ≤ C * ‖S x‖ := by
    refine hp.2 x _ (mul_nonneg hC.le (norm_nonneg _)) fun a ↦ ?_
    have heq : q a (T x) = a.val x := congrArg (fun L : StrongDual ℝ F ↦ L x) (he a)
    calc
      ‖a.val x‖ = ‖q a (insertCoordinates D (S x))‖ :=
        congrArg norm ((hs a (T x)).trans heq).symm
      _ ≤ ‖q a‖ * ‖insertCoordinates D (S x)‖ := (q a).le_opNorm _
      _ ≤ _ := mul_le_mul ((hb a).trans (mul_le_of_le_one_right hC.le (hp.1 a)))
        ((insertCoordinates D).norm_map _).le (norm_nonneg _) hC.le
  have hu : AntilipschitzWith (⟨C, hC.le⟩ : ℝ≥0) S := S.antilipschitz_of_bound hl
  exact ⟨D, hd, hu.isEmbedding S.continuous⟩

/-- An embedding into c₀ with separable coefficients forces separability
on any space with a countable norming family. -/
theorem HasCountableNormingFamily.separableSpace_of_c0_embedding [SeparableSpace E]
    (h : HasCountableNormingFamily F) {T : F →L[ℝ] C₀(I, E)} (ht : IsEmbedding T) :
    SeparableSpace F := by
  obtain ⟨D, hd, he⟩ := h.exists_countable_restriction ht
  have : Countable D := hd.to_subtype
  have : SeparableSpace C₀(D, E) := separableSpace_vector_of_countable
  exact he.separableSpace

/-- A dense operator in the opposite direction has the same consequence. -/
theorem HasCountableNormingFamily.separableSpace_of_c0_denseRange [SeparableSpace E]
    (h : HasCountableNormingFamily F) {T : C₀(I, E) →L[ℝ] F} (ht : DenseRange T) :
    SeparableSpace F := by
  obtain ⟨A, ha, hp⟩ := h
  have : Countable A := ha.to_subtype
  exact separableSpace_of_denseRange_of_separating _ hp.separates ht

end TopologyByExample.Banach
