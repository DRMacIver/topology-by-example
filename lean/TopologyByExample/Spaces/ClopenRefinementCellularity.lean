/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ClopenRefinementCylinders
public import Mathlib.Topology.Constructions

/-!
# The countable chain condition from raw cylinders

A finite prescription can be read both on the points and in the full binary
cube. Compatible prescriptions have a common realization on the points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.ClopenRefinement

variable {I J X : Type*}

/-- The two kinds of coordinates belong to disjoint summands of the full cube. -/
def cube (F : Finset I) (G : Finset J) (p : I → Bool) (q : J → Bool) : Set (I ⊕ J → Bool) :=
  cylinder (fun i z ↦ z (.inl i)) (fun j z ↦ z (.inr j)) F G p q

/-- A finite prescription defines an open subset of the full binary cube. -/
theorem cube_open (F : Finset I) (G : Finset J) (p : I → Bool) (q : J → Bool) :
    IsOpen (cube F G p q) := by
  simp only [cube, cylinder, ofPred_and, ofPred_forall]
  apply IsOpen.inter
  · exact isOpen_biInter_finset fun i _ ↦
      (isOpen_discrete ({p i} : Set Bool)).preimage
        (show Continuous (fun z : I ⊕ J → Bool ↦ z (.inl i)) from continuous_apply _)
  · exact isOpen_biInter_finset fun j _ ↦
      (isOpen_discrete ({q j} : Set Bool)).preimage
        (show Continuous (fun z : I ⊕ J → Bool ↦ z (.inr j)) from continuous_apply _)

/-- Transfer the countable chain condition from the full cube, assuming every
finite pattern in the original coordinates is realized. -/
theorem Refines.ccc {a : I → X → Bool} {t f : J → X → Bool} {L : Set J}
    (hr : Refines a t f L)
    (hi : ∀ F G p q, (cylinder a t F G p q).Nonempty)
    (hc : ∀ S : Set (Set (I ⊕ J → Bool)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set X), (∀ U ∈ S, IsOpen[stage a f L] U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  classical
  intro S ho hd
  choose F G p q _ hs using fun U : S ↦
    hr _ (ho _ U.property).1 (ho _ U.property).2
  let V (U : S) := cube (F U) (G U) (p U) (q U)
  have hn (U : S) : (V U).Nonempty :=
    ⟨Sum.elim (p U) (q U), fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩
  have he (U W : S) (z : I ⊕ J → Bool) (hu : z ∈ V U) (hw : z ∈ V W) : U = W := by
    obtain ⟨x, hx⟩ := hi (F U ∪ F W) (G U ∪ G W) (fun i ↦ z (.inl i)) (fun j ↦ z (.inr j))
    have hm (T : S) (ht : z ∈ V T) (hf : F T ⊆ F U ∪ F W)
        (hg : G T ⊆ G U ∪ G W) : x ∈ T.val :=
      hs T ⟨fun i h ↦ (hx.1 i (hf h)).trans (ht.1 i h),
        fun j h ↦ (hx.2 j (hg h)).trans (ht.2 j h)⟩
    by_contra hne
    exact disjoint_left.mp (hd U.property W.property (fun h ↦ hne (Subtype.ext h)))
      (hm _ hu Finset.subset_union_left Finset.subset_union_left)
      (hm _ hw Finset.subset_union_right Finset.subset_union_right)
  have hv : Injective V := by
    intro U W h
    obtain ⟨z, hz⟩ := hn U
    exact he U W z hz (h ▸ hz)
  have count := hc (range V) (forall_mem_range.mpr fun U ↦ ⟨cube_open _ _ _ _, hn U⟩) (by
    rintro _ ⟨U, rfl⟩ _ ⟨W, rfl⟩ h
    exact disjoint_left.mpr fun z hu hw ↦ h (congrArg V (he U W z hu hw)))
  have := count.to_subtype
  exact countable_coe_iff.mp (Equiv.ofInjective V hv).injective.countable

end TopologyByExample.ClopenRefinement
