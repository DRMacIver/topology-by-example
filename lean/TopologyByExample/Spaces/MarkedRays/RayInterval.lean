/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.MarkedRays.RaySigns
public import TopologyByExample.Theorems.Disconnectedness
import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Analysis.Convex.PathConnected

/-!
# Path images in a countable extension of the rays

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Rays

private abbrev A := Ioi (0 : ℝ)

/-- A nonconstant path on a positive ray covers an open interval of one of the old rays. -/
public theorem exists_interval {ι : Type} [PartialOrder ι] [Finite ι]
    {X : Type} [TopologicalSpace X] [T1Space X] (a : Y ι → X) (ha : IsOpenEmbedding a)
    (hc : (range a)ᶜ.Countable) (f : Ioi (0 : ℝ) → X) (hf : Continuous f)
    (hn : (range f).Nontrivial) :
    ∃ i : ι, ∃ U : Set (Ioi (0 : ℝ)), IsOpen U ∧ U.Nonempty ∧
      ∀ r ∈ U, a (Y.mk i r) ∈ range f := by
  by_contra h
  have sparse_image (V : Set A) (hv : IsPreconnected V) (hs : V ⊆ f ⁻¹' range a) :
      (f '' V).Subsingleton := by
    let S := a ⁻¹' (f '' V)
    have he : a '' S = f '' V := image_preimage_eq_of_subset (image_subset_iff.mpr hs)
    have hcon : IsPreconnected S :=
      ha.toIsEmbedding.toIsInducing.isPreconnected_image.mp (he.symm ▸ hv.image f hf.continuousOn)
    rw [← he]
    apply Set.Subsingleton.image
    apply sparse S hcon
    intro i l r hl hr
    by_contra! hg
    have hv' := (isOpen_Ioo (a := l) (b := r)).preimage
      (continuous_subtypeVal (p := (· ∈ Ioi (0 : ℝ))))
    obtain ⟨t, ht, htr⟩ := exists_between hr
    apply h
    refine ⟨i, _, hv', ⟨⟨t, hl.trans_lt ht⟩, ht, htr⟩, fun s hs' ↦ ?_⟩
    obtain ⟨v, hv, heq, hh⟩ := hg s.val hs'.1 hs'.2
    rw [← show v = Y.mk i s from Y.ext heq (Subtype.ext hh)]
    exact image_subset_range _ _ hv
  obtain ⟨D, hd, hd'⟩ := exists_countable_dense A
  have : LocallyConnectedSpace A := isOpen_Ioi.locallyConnectedSpace
  have hr : (range f).Countable := by
    apply (hc.union (hd.image f)).mono
    rintro _ ⟨x, rfl⟩
    by_cases hx : f x ∈ range a
    · obtain ⟨V, ⟨ho, hm, hco⟩, hs⟩ := (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp
        ((ha.isOpen_range.preimage hf).mem_nhds hx)
      obtain ⟨y, hy, hyd⟩ := hd'.inter_open_nonempty V ho hco.nonempty
      exact Or.inr ⟨y, hyd, sparse_image V hco.isPreconnected hs
        (mem_image_of_mem f hy) (mem_image_of_mem f hm)⟩
    exact Or.inl hx
  have := hr.to_subtype
  have : TotallyPathDisconnectedSpace (range f) := TotallyPathDisconnectedSpace.of_countable
  have : PathConnectedSpace A := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Ioi (0 : ℝ)).isPathConnected nonempty_Ioi)
  obtain ⟨_, ⟨x, rfl⟩, _, ⟨y, rfl⟩, hxy⟩ := hn
  exact hxy (congrArg Subtype.val (TotallyPathDisconnectedSpace.eq_of_joined _ _
    ((PathConnectedSpace.joined x y).map hf.rangeFactorization)))

end TopologyByExample.Rays
