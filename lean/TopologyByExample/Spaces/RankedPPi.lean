/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPWeight
public import TopologyByExample.Theorems.Sapirovskii.Basic

/-!
# Every point has large local π-character

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

open Sapirovskii

variable {A : Type} [Nonempty A] {q : Mode}

/-- An untested valid coordinate takes both values inside any countable cylinder. -/
theorem both (x : Space A q) {K : Set (Label A)} (hk : K.Countable)
    {i : Label A} (hi : i ∈ valids A) (hn : i ∉ K) :
    ∃ y ∈ box x K, ∃ z ∈ box x K, i ∈ y.val ∧ i ∉ z.val := by
  let S := x.val ∩ K
  have hs : S ∈ parts (valids A) :=
    ⟨hk.mono inter_subset_right, inter_subset_left.trans (subset_full q x.mem).2⟩
  let z := includeSet A q ⟨S, hs⟩
  let y := includeSet A q ⟨insert i S, hs.1.insert _, insert_subset hi hs.2⟩
  refine ⟨y, ?_, z, ?_, mem_insert _ _, fun h ↦ hn h.2⟩
  · intro j hj
    exact ⟨fun h ↦ h.elim (fun e ↦ (hn ((show j = i from e) ▸ hj)).elim) And.left,
      fun h ↦ Or.inr ⟨h, hj⟩⟩
  exact fun _ hj ↦ ⟨And.left, fun h ↦ ⟨h, hj⟩⟩

theorem pi_lb {x : Space A q} {B : Set (Set (Space A q))} (hb : IsLocalPiBase x B) :
    size A ≤ #B := by
  choose y hy using fun b : B ↦ (hb.1 b.val b.property).2
  choose K hk hs using fun b : B ↦ isOpen_iff.mp (hb.1 b.val b.property).1 _ (hy b)
  apply cover_labels K (fun b ↦ countable_le (hk b))
  intro i hi
  obtain ⟨V, hv, ht⟩ := hb.2 (box x {i})
    (box_clopen x (countable_singleton _)).isOpen mem_box
  let b : B := ⟨V, hv⟩
  apply mem_iUnion.mpr
  refine ⟨b, ?_⟩
  by_contra hn
  obtain ⟨u, hu, v, hv, h1, h2⟩ := both (y b) (hk b) hi hn
  exact h2 ((ht (hs b hv) i rfl).mpr ((ht (hs b hu) i rfl).mp h1))

theorem local_pi (x : Space A q) : Cardinals.localPiCharacter _ x = size A := by
  obtain ⟨B, hb, hB⟩ := Cardinals.exists_basis_mk_le_weight (Space A q)
  let C := {b ∈ B | x ∈ b}
  have hc : IsLocalPiBase x C := by
    refine ⟨fun b h ↦ ⟨hb.isOpen h.1, x, h.2⟩, fun U ho hx ↦ ?_⟩
    obtain ⟨b, h, hxb, hs⟩ := hb.exists_subset_of_mem_open hx ho
    exact ⟨b, ⟨h, hxb⟩, hs⟩
  let T := {κ : Cardinal | ∃ D : Set (Set (Space A q)),
    (∀ b ∈ D, IsOpen b ∧ b.Nonempty) ∧ (∀ U, IsOpen U → x ∈ U → ∃ b ∈ D, b ⊆ U) ∧ #D = κ}
  have hm : #C ∈ T := ⟨C, hc.1, hc.2, rfl⟩
  refine le_antisymm ((csInf_le (OrderBot.bddBelow _) hm).trans ?_) ?_
  · exact (mk_le_mk_of_subset (show C ⊆ B from fun _ h ↦ h.1)).trans
      (hB.trans_eq (weight_eq A q))
  obtain ⟨D, ho, hp, he⟩ := csInf_mem (show T.Nonempty from ⟨_, hm⟩)
  exact (pi_lb (x := x) (B := D) ⟨ho, hp⟩).trans_eq he

end TopologyByExample.RankedP
