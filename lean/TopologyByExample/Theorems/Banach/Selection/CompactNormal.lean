/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.Paracompactness

/-!
# Collectionwise normality from normality and countable compactness

A discrete family has only finitely many nonempty members in a
countably compact space. Normality suffices to expand such families
of closed sets to pairwise disjoint open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X ι : Type*} [TopologicalSpace X] [NormalSpace X]

/-- A pairwise disjoint closed family with only finitely many nonempty
members admits pairwise disjoint open expansions. -/
theorem disjoint_open_expansion_of_finite_nonempty {F : ι → Set X}
    (hc : ∀ i, IsClosed (F i)) (hd : Pairwise fun i j ↦ Disjoint (F i) (F j))
    (hf : {i | (F i).Nonempty}.Finite) :
    ∃ U : ι → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, F i ⊆ U i) ∧
      Pairwise (fun i j ↦ Disjoint (U i) (U j)) := by
  classical
  let I := {i | (F i).Nonempty}
  let J (i : ι) := I \ {i}
  have hj (i : ι) : (J i).Finite := hf.sdiff
  have hsep (i : ι) : SeparatedNhds (F i) (⋃ j ∈ J i, F j) := by
    refine normal_separation (hc i) ((hj i).isClosed_biUnion (fun j _ ↦ hc j)) ?_
    refine disjoint_left.mpr ?_
    intro x hx he
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp he
    exact disjoint_left.mp (hd (show j ≠ i from hj.2)) hxj hx
  choose U V hu hv hU hV hp using hsep
  let W (i : ι) := if i ∈ I then U i ∩ ⋂ j ∈ J i, V j else ∅
  refine ⟨W, fun i ↦ ?_, fun i x hx ↦ ?_, fun i j hij ↦ ?_⟩
  · unfold W
    split
    · exact (hu _).inter ((hj _).isOpen_biInter fun _ _ ↦ hv _)
    · exact isOpen_empty
  · rw [show W i = _ from ite_eq_left (show i ∈ I from ⟨x, hx⟩)]
    exact ⟨hU i hx, mem_iInter₂.mpr fun j hj ↦ hV j
      (mem_iUnion₂.mpr ⟨i, ⟨⟨x, hx⟩, Ne.symm hj.2⟩, hx⟩)⟩
  · change Disjoint (W i) (W j)
    unfold W
    split_ifs with hi hj
    · refine disjoint_left.mpr fun x hx hx' ↦ disjoint_left.mp (hp i) hx.1 ?_
      exact mem_iInter₂.mp hx'.2 i ⟨hi, hij⟩
    all_goals simp

/-- A normal countably compact space is collectionwise normal. -/
theorem collectionwiseNormalSpace_of_countablyCompact_normal [CountablyCompactSpace X] :
    CollectionwiseNormalSpace X := by
  constructor
  intro S hc hd
  exact disjoint_open_expansion_of_finite_nonempty (fun i ↦ hc _ i.property)
    hd.pairwiseDisjoint hd.locallyFinite.finite_nonempty_of_countablyCompactSpace

end TopologyByExample
