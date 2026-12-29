/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSpread.ClosedChain
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
import TopologyByExample.Theorems.Separation

/-!
# Real functions with bounded support in the first uncountable ordinal

The functions vanishing past a common bound form a closed subspace
with only countably many relevant coordinates. Thus any compact image
of a space of countable spread consisting of functions with bounded
support is perfectly normal. If every coordinate is active somewhere,
the image is nonseparable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CountableSpread

open Set TopologicalSpace

variable {Y : Set (OmegaOne → ℝ)}

/-- Functions vanishing beyond a given ordinal. -/
private def segment (Y : Set (OmegaOne → ℝ)) (a : OmegaOne) : Set Y :=
  {y | ∀ i, a < i → y.val i = 0}

private theorem segment_mono (Y : Set (OmegaOne → ℝ)) : Monotone (segment Y) :=
  fun _ _ h _ hz i hi ↦ hz i (h.trans_lt hi)

private theorem segment_closed (Y : Set (OmegaOne → ℝ)) (a : OmegaOne) :
    IsClosed (segment Y a) := by
  simp only [segment, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_apply i).comp continuous_subtypeVal) continuous_const

private theorem segment_hl [CompactSpace Y] (a : OmegaOne) :
    HereditarilyLindelofSpace (segment Y a) := by
  have := (OmegaOne.countable_Iic a).to_subtype
  have : CompactSpace (segment Y a) := isCompact_iff_compactSpace.mp (segment_closed Y a).isCompact
  let f : segment Y a → Iic a → ℝ := fun y i ↦ y.val.val i
  have hf : Continuous f := continuous_pi fun i ↦
    (continuous_apply i.val).comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hi : Function.Injective f := by
    intro y z h
    refine Subtype.ext (Subtype.ext (funext fun i ↦ ?_))
    rcases le_or_gt i a with hi | hi
    · exact congrFun h ⟨i, hi⟩
    · exact (y.property i hi).trans (z.property i hi).symm
  exact (hf.isClosedEmbedding hi).isEmbedding.isInducing.hereditarilyLindelofSpace

/-- A compact image of a space of countable spread in the Σ-product of ω₁
real lines is perfectly normal. -/
theorem perfectlyNormal_of_bounded_support {X : Type*} [TopologicalSpace X] [CountableSpread X]
    [CompactSpace Y] {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f)
    (hb : ∀ y : Y, ∃ a, ∀ i, a < i → y.val i = 0) : PerfectlyNormalSpace Y := by
  have := hereditarilyLindelof_of_closed_chain hf hs _ (segment_mono Y) (segment_closed Y)
    segment_hl hb
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

/-- A separable subspace of the Σ-product uses only boundedly many coordinates. -/
theorem not_separable_of_bounded_support (hb : ∀ y : Y, ∃ a, ∀ i, a < i → y.val i = 0)
    (h : ∀ i, ∃ y : Y, y.val i ≠ 0) : ¬ SeparableSpace Y := by
  rintro ⟨s, hs, hd⟩
  choose b hB using hb
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hs.image b)
  have hsub : s ⊆ segment Y a := fun y hy ↦
    segment_mono Y (ha (mem_image_of_mem b hy)) (hB y)
  obtain ⟨i, hi⟩ := exists_gt a
  obtain ⟨y, hy⟩ := h i
  exact hy (closure_minimal hsub (segment_closed Y a) (hd y) i hi)

end TopologyByExample.CountableSpread
