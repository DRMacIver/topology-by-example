/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaWeight
public import TopologyByExample.Theorems.PiBases

/-!
# Local π-character for all four rules

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

open Sapirovskii

variable {A : Type} [Nonempty A] {q : Rule}

/-- Every member of a local π-base can be shrunk to a nonempty countable test.
Together those tests must use all available coordinates. -/
theorem pi_lower {x : Model A q} {B : Set (Set (Model A q))} (hb : IsLocalPiBase x B) :
    size A ≤ #B := by
  choose y hy using fun b : B ↦ (hb.1 b.val b.property).2
  choose K hk hs using fun b : B ↦ RankedP.isOpen_iff.mp (hb.1 b.val b.property).1 _ (hy b)
  refine labels_cover (q := q) K (fun b ↦ countable_le (hk b)) ?_
  intro i hi
  obtain ⟨V, hv, ht⟩ := hb.2 (box x {i})
    (box_clopen x (countable_singleton _)).isOpen mem_box
  let b : B := ⟨V, hv⟩
  refine mem_iUnion.mpr ⟨b, ?_⟩
  by_contra hn
  let S := (y b).val ∩ K b
  have hm : S ∈ parts (labels A q) :=
    ⟨(hk b).mono inter_subset_right, inter_subset_left.trans (bound (y b).mem).2⟩
  let z := smallPoint A q ⟨S, hm⟩
  let w := smallPoint A q ⟨insert i S, hm.1.insert _, insert_subset hi hm.2⟩
  have hz : z ∈ box (y b) (K b) := fun _ hj ↦ ⟨And.left, fun h ↦ ⟨h, hj⟩⟩
  have hw : w ∈ box (y b) (K b) := fun j hj ↦
    ⟨fun h ↦ h.elim (fun e ↦ (hn ((show j = i from e) ▸ hj)).elim) And.left,
      fun h ↦ Or.inr ⟨h, hj⟩⟩
  have hpos : i ∈ x.val := (ht (hs b hw) i rfl).mp (mem_insert _ _)
  exact hn ((ht (hs b hz) i rfl).mpr hpos).2

theorem local_pi_eq (x : Model A q) : Cardinals.localPiCharacter _ x = size A := by
  obtain ⟨B, hb, hB⟩ := Cardinals.exists_basis_mk_le_weight (Model A q)
  let C := {b ∈ B | x ∈ b}
  have hc : IsLocalPiBase x C := by
    refine ⟨fun b h ↦ ⟨hb.isOpen h.1, x, h.2⟩, fun U ho hx ↦ ?_⟩
    obtain ⟨b, h, hxb, hs⟩ := hb.exists_subset_of_mem_open hx ho
    exact ⟨b, ⟨h, hxb⟩, hs⟩
  let T := {κ : Cardinal | ∃ D : Set (Set (Model A q)),
    (∀ b ∈ D, IsOpen b ∧ b.Nonempty) ∧ (∀ U, IsOpen U → x ∈ U → ∃ b ∈ D, b ⊆ U) ∧ #D = κ}
  have hm : #C ∈ T := ⟨C, hc.1, hc.2, rfl⟩
  refine le_antisymm ((csInf_le (OrderBot.bddBelow _) hm).trans ?_) ?_
  · exact (mk_le_mk_of_subset (show C ⊆ B from fun _ h ↦ h.1)).trans
      (hB.trans_eq (weight A q))
  obtain ⟨D, ho, hp, he⟩ := csInf_mem (show T.Nonempty from ⟨_, hm⟩)
  exact (pi_lower (x := x) (B := D) ⟨ho, hp⟩).trans_eq he

end TopologyByExample.RankedSigma
