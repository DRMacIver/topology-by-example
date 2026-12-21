/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.TinyBundle026
import Mathlib.Tactic.TypeStar

/-!
# Closed discrete subsets of a product

Every point of a closed discrete subset projects to a closed point
of the second factor. If there is at most one such point then the
whole subset lies in a single copy of the first factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A factor with at most one closed point preserves collectionwise
Hausdorffness of the other factor. -/
theorem collectionwiseHausdorffSpace_prod_of_unique_closedPoint [CollectionwiseHausdorffSpace X]
    (h : ∀ x y : Y, IsClosed ({x} : Set Y) → IsClosed ({y} : Set Y) → x = y) :
    CollectionwiseHausdorffSpace (X × Y) := by
  constructor
  intro D hc hd
  rcases isEmpty_or_nonempty D with hD | hn
  · exact ⟨fun p ↦ isEmptyElim p, fun p ↦ isEmptyElim p, fun p ↦ isEmptyElim p,
      fun p ↦ isEmptyElim p⟩
  obtain ⟨d⟩ := hn
  have hp (p : D) : IsClosed ({p.val.2} : Set Y) := by
    have := hd.to_subtype
    have hs : IsClosed ({p.val} : Set (X × Y)) := by
      simpa only [image_singleton] using
        hc.isClosedMap_subtypeVal _ (isClosed_singleton (x := p))
    have he : (Prod.mk p.val.1) ⁻¹' {p.val} = {p.val.2} := by
      ext y
      simp [Prod.ext_iff]
    rw [← he]
    exact hs.preimage (continuous_const.prodMk continuous_id)
  have hs (p : D) := h _ _ (hp p) (hp d)
  let i (x : X) := (x, d.val.2)
  have hi : IsEmbedding i := isEmbedding_prodMkLeft _
  let S := i ⁻¹' D
  have hcS : IsClosed S := hc.preimage hi.continuous
  have hdS : IsDiscrete S := hd.preimage hi.continuous.continuousOn hi.injective
  let index (p : D) : S := ⟨p.val.1, by
    change (p.val.1, d.val.2) ∈ D
    rw [← hs p]
    exact p.property⟩
  have hinj : Function.Injective index := fun p q he ↦
    Subtype.ext (Prod.ext (congrArg Subtype.val he) ((hs p).trans (hs q).symm))
  obtain ⟨U, ho, hm, hu⟩ := CollectionwiseHausdorffSpace.expand S hcS hdS
  refine ⟨fun p ↦ Prod.fst ⁻¹' U (index p), fun _ ↦ (ho _).preimage continuous_fst,
    fun p ↦ hm (index p), ?_⟩
  exact fun p q hpq ↦ (hu (hinj.ne hpq)).preimage Prod.fst

/-- A closed horizontal slice inherits countable extent. -/
theorem countableExtent_of_prod_hasClosedPoint [HasClosedPoint Y]
    (h : ∀ s : Set (X × Y), ¬ s.Countable → ∃ p, AccPt p (𝓟 s)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  obtain ⟨y, hy⟩ := HasClosedPoint.exists_isClosed (X := Y)
  have hi : IsClosedEmbedding (fun x : X ↦ (x, y)) := by
    refine ⟨isEmbedding_prodMkLeft _, ?_⟩
    have he : range (fun x : X ↦ (x, y)) = Prod.snd ⁻¹' {y} := by
      ext ⟨x, z⟩
      simp [eq_comm]
    rw [he]
    exact hy.preimage continuous_snd
  exact countableExtent_of_isClosedEmbedding hi h

end TopologyByExample
