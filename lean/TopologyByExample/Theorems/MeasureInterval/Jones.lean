/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras

/-!
# A bound on discrete subsets of normal subspaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.MeasureInterval

open Cardinal hiding univ
open Cardinals

universe u

/-- For a normal subspace, closed discrete sets lying inside the
interior of its ambient closure are bounded in terms of the ambient
regular open algebra. -/
theorem jones {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [NormalSpace Y]
    {e : Y → X} (he : IsEmbedding e) {D : Set Y} (hc : IsClosed D) (hd : IsDiscrete D)
    (hs : e '' D ⊆ interior (closure (range e))) : 2 ^ #D ≤ regularOpenCount X := by
  let r := fun U : {U : Set X | IsRegularOpen U} ↦ (e ∘ (Subtype.val : D → Y)) ⁻¹' U.val
  have h : Surjective r := by
    intro A
    have hclosed (B : Set D) : IsClosed ((Subtype.val : D → Y) '' B) := by
      have : DiscreteTopology D := hd.to_subtype
      exact hc.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp (isClosed_discrete B)
    obtain ⟨U, V, hu, hv, ha, hb, huv⟩ := normal_separation (hclosed A) (hclosed Aᶜ)
      ((disjoint_image_iff Subtype.val_injective).mpr disjoint_compl_right)
    obtain ⟨G, hg, rfl⟩ := he.isInducing.isOpen_iff.mp hu
    obtain ⟨H, hh, rfl⟩ := he.isInducing.isOpen_iff.mp hv
    let W := G ∩ interior (closure (range e))
    refine ⟨⟨interior (closure W), isRegularOpen_interior_closure W⟩, ?_⟩
    ext x
    constructor
    · intro hx
      by_contra hn
      have hhx : e x ∈ H := hb (mem_image_of_mem Subtype.val hn)
      obtain ⟨y, hy, hgy, hcl⟩ := mem_closure_iff.mp (interior_subset hx) H hh hhx
      obtain ⟨_, ⟨hz, hz'⟩, z, rfl⟩ := mem_closure_iff.mp (interior_subset hcl) _
        (hg.inter hh) ⟨hgy, hy⟩
      exact disjoint_left.mp huv (show z ∈ e ⁻¹' G from hz) hz'
    intro hx
    have hw : e x ∈ W :=
      ⟨ha (mem_image_of_mem Subtype.val hx), hs (mem_image_of_mem e x.property)⟩
    exact interior_maximal subset_closure (hg.inter isOpen_interior) hw
  rw [← mk_set]
  exact (mk_le_of_surjective h).trans (le_max_right _ _)

/-- In particular, every closed discrete subset of a normal space
has at most as many subsets as there are regular open sets, with
the cardinal invariant floored at ℵ₀. -/
theorem normal_bound {X : Type u} [TopologicalSpace X] [NormalSpace X]
    {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D) : 2 ^ #D ≤ regularOpenCount X :=
  jones (.id (X := X)) hc hd (by simp)

end TopologyByExample.MeasureInterval
