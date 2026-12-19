/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompleteArcSpace
public import TopologyByExample.Theorems.CountableDispersionSet
import Mathlib.Topology.Order.IntermediateValue
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A countable dispersion set for the complete arc space

Remove every vertex and every point with a rational edge coordinate.
A preconnected subset of the remainder lies on one edge, where it is
a preconnected subset of the irrationals.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.CompleteArcSpace

variable {X : Type*} [TopologicalSpace X]

/-- Once the vertices are removed, each open edge is relatively clopen. -/
private theorem on_edge {A : Set (CompleteArcSpace X)} (hp : IsPreconnected A)
    (hv : ∀ x : X, vertex x ∉ A) {e : Edge X} {t : OpenI} (ht : edgePt e t ∈ A) :
    A ⊆ range (edgePt e) := by
  let B := ⋃ d : Edge X, ⋃ (_ : d ≠ e), range (edgePt d)
  have hb : IsOpen B := isOpen_iUnion fun d ↦
    isOpen_iUnion fun _ ↦ (isOpenEmbedding_edgePt d).isOpen_range
  refine hp.subset_left_of_subset_union (isOpenEmbedding_edgePt e).isOpen_range hb ?_ ?_
    ⟨edgePt e t, ht, mem_range_self t⟩
  · refine disjoint_left.mpr ?_
    rintro _ ⟨u, rfl⟩ hu
    obtain ⟨d, hd, v, he⟩ := mem_iUnion₂.mp hu
    exact hd (edgePt_eq_iff.mp he).1
  · rintro (x | ⟨d, u⟩) h
    · exact (hv x h).elim
    by_cases hde : d = e
    · subst d
      exact Or.inl (mem_range_self u)
    exact Or.inr (mem_iUnion₂.mpr ⟨d, hde, mem_range_self u⟩)

/-- Countably many vertices give countably many open edges. Removing the
vertices and the rational points of those edges leaves a totally disconnected set. -/
public theorem hasCountableDispersionSet [Countable X] :
    HasCountableDispersionSet (CompleteArcSpace X) := by
  let R := range (fun q : ℚ ↦ (q : ℝ))
  let Q := (Subtype.val : OpenI → ℝ) ⁻¹' R
  have hq : Q.Countable := (countable_range _).preimage Subtype.val_injective
  let D := range (vertex : X → CompleteArcSpace X) ∪ ⋃ e : Edge X, edgePt e '' Q
  refine ⟨D, (countable_range _).union (countable_iUnion fun e ↦ hq.image (edgePt e)), ?_⟩
  have hirr : IsTotallyDisconnected Rᶜ := by
    refine isTotallyDisconnected_iff_lt.mpr ?_
    intro x _ y _ hxy
    obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hxy
    exact ⟨q, fun h ↦ h (mem_range_self q), hxq, hqy⟩
  intro A ha hp
  have hv (x : X) : vertex x ∉ A := fun h ↦ ha h (Or.inl (mem_range_self x))
  rintro (x | ⟨e, t⟩) hx y hy
  · exact (hv x hx).elim
  have hsub := on_edge hp hv (e := e) (t := t) hx
  obtain ⟨u, rfl⟩ := hsub hy
  let S := edgePt e ⁻¹' A
  have hs : IsPreconnected S := by
    apply (isOpenEmbedding_edgePt e).isInducing.isPreconnected_image.mp
    rwa [show edgePt e '' S = A from image_preimage_eq_of_subset hsub]
  have hn : Subtype.val '' S ⊆ Rᶜ := by
    rintro _ ⟨v, hv, rfl⟩ hqv
    exact ha hv (Or.inr (mem_iUnion.mpr ⟨e, v, hqv, rfl⟩))
  have he := hirr _ hn (hs.image _ continuous_subtypeVal.continuousOn)
  exact congrArg (edgePt e) (Subtype.ext (he ⟨t, hx, rfl⟩ ⟨u, hy, rfl⟩))

assert_standard_axioms hasCountableDispersionSet

end TopologyByExample.CompleteArcSpace
