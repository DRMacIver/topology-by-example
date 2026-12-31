/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Controlling subcovers by disjoint open families

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ExtremalExtent

open Cardinal hiding univ

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In a para-Lindelöf space every cover has a subcover of size
bounded by the size of a disjoint open family times ℵ₀. -/
theorem disjoint_subcover [h : ParaLindelofSpace X] {I : Type u} (U : I → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ A : Set (Set X), (∀ W ∈ A, IsOpen W ∧ W.Nonempty) ∧ A.PairwiseDisjoint id ∧
      ∃ S : Set I, #S ≤ #A * ℵ₀ ∧ ⋃ i ∈ S, U i = univ := by
  obtain ⟨V, hv, hl⟩ := h.refineCover (range U) (forall_mem_range.mpr ho)
    (by rwa [sUnion_range])
  let meet (W : Set X) := {B ∈ V 0 | (B ∩ W).Nonempty}
  let P (W : Set X) := IsOpen W ∧ W.Nonempty ∧ (meet W).Countable
  obtain ⟨A, ha⟩ := zorn_subset {A : Set (Set X) | A ⊆ {W | P W} ∧ A.PairwiseDisjoint id}
    fun c hc hchain ↦ ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hc h).1,
      (pairwiseDisjoint_sUnion hchain.directedOn).2 fun _ h ↦ (hc h).2⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
  let F := ⋃ W ∈ A, meet W
  have hF : #F ≤ #A * ℵ₀ := (mk_biUnion_le meet A).trans
    (mul_le_mul' le_rfl (ciSup_le' fun W ↦
      mk_le_aleph0_iff.mpr (ha.prop.1 W.property).2.2.to_subtype))
  have hB (B : F) : ∃ i, B.val ⊆ U i := by
    obtain ⟨W, _, hb, _⟩ := mem_iUnion₂.mp B.property
    obtain ⟨_, ⟨i, rfl⟩, hs⟩ := (hv 0).refines _ hb
    exact ⟨i, hs⟩
  choose f hf using hB
  refine ⟨A, fun W hw ↦ ⟨(ha.prop.1 hw).1, (ha.prop.1 hw).2.1⟩, ha.prop.2,
    range f, mk_range_le.trans hF, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨B, hb, hx⟩ := Refinements.member (hv 0).cover x
  suffices hm : B ∈ F by
    let b : F := ⟨B, hm⟩
    exact mem_iUnion₂.mpr ⟨f b, mem_range_self _, hf b hx⟩
  obtain ⟨T, ht, htc⟩ := hl x
  let W := B ∩ interior T
  have hw : P W := ⟨((hv 0).isOpen B hb).inter isOpen_interior,
    ⟨x, hx, mem_interior_iff_mem_nhds.mpr ht⟩,
    by
      apply htc.mono
      rintro C ⟨hc, y, hy, _, hy'⟩
      exact ⟨hc, y, hy, interior_subset hy'⟩⟩
  by_contra hn
  have hd (Z) (hz : Z ∈ A) : Disjoint W Z := disjoint_left.mpr fun y hy h ↦
    hn (mem_iUnion₂.mpr ⟨Z, hz, hb, y, hy.1, h⟩)
  have hin : insert W A ⊆ {W | P W} ∧ (insert W A).PairwiseDisjoint id :=
    ⟨insert_subset hw ha.prop.1, ha.prop.2.insert fun Z hz _ ↦ hd Z hz⟩
  have he := ha.eq_of_subset hin (subset_insert W A)
  exact hw.2.1.ne_empty (disjoint_self.mp (hd W (he ▸ mem_insert W A)))

end TopologyByExample.ExtremalExtent
