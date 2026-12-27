/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchDiamond

/-!
# The converse row and ladder tests

Any diagonal test supplies a suitable row table. Every accumulation point
of a set is the endpoint of a ladder drawn from the set in its own patch.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.System

open Set Filter Topology Construction

variable (P : System)

theorem labelled_iff : IsGδ (Set.diagonal P.Space) ↔ P.Labelled := by
  classical
  refine ⟨fun h ↦ ?_, P.diagonal⟩
  obtain ⟨W, hw, hd⟩ := isGδ_iff_eq_iInter_nat.mp h
  have hs (n) : Set.diagonal P.Space ⊆ W n := hd ▸ iInter_subset _ n
  let d (a) (i) := (defaultRow a).val (Nat.unpair i).1
  let f (a) (i) := if (P.point a, P.point (d a i)) ∈ W (Nat.unpair i).2 then a else d a i
  have hl (a i) : f a i ≤ a := by
    unfold f
    split
    · exact le_rfl
    exact (defaultRow _).le _
  have he (a b) (hb : b < a) : ∃ i, f a i = b := by
    obtain ⟨j, hj⟩ := (defaultRow a).lists b hb
    have hn : (P.point a, P.point b) ∉ ⋂ n, W n := by
      rw [← hd]
      exact fun h ↦ hb.ne (P.point.injective h).symm
    rw [mem_iInter, not_forall] at hn
    obtain ⟨n, hn⟩ := hn
    exact ⟨Nat.pair j n, by simp [f, d, hj, hn]⟩
  have hf (a) : {i | f a i = a}.Infinite := by
    have hi : Function.Injective (fun j ↦ Nat.pair j 0) :=
      fun _ _ h ↦ (Nat.pair_eq_pair.mp h).1
    apply ((defaultRow a).fixed.image hi.injOn).mono
    rintro _ ⟨j, hj, rfl⟩
    change (defaultRow a).val j = a at hj
    simp [f, d, hj]
  refine ⟨fun a ↦ ⟨f a, hl a, he a, hf a⟩, fun a i ↦ ?_⟩
  obtain ⟨V, ho, ha, hv⟩ :=
    SatG.exists_box (hw (Nat.unpair i).2) (hs _) (P.point a)
  refine ⟨P.point ⁻¹' V, open_iff.mp ho a ha, fun y hy hz ↦ ?_⟩
  change P.point (f y i) ∈ V at hz
  change f y i = y
  unfold f at hz ⊢
  split
  · rfl
  next hn =>
    rw [ite_eq_right hn] at hz
    exact (hn (hv ⟨hy, hz⟩)).elim

theorem ladder_of_accumulation {A : Set OmegaOne} {x}
    (h : AccPt (P.point x) (𝓟 (P.point '' A))) :
    ∃ L : Ladder x, range L.seq ⊆ P.patch x ∩ A := by
  have hcut (b) : ∃ y ∈ P.patch x ∩ A, y ∈ cut x b ∧ y < x := by
    obtain ⟨z, ⟨hz, ha⟩, he⟩ := accPt_iff_nhds.mp h _
      ((P.piece_open _).mem_nhds (P.piece_mem x b))
    obtain ⟨y, ⟨hy, hby⟩, rfl⟩ := hz
    rw [← mem_preimage, preimage_image_eq _ P.point.injective] at ha
    exact ⟨y, ⟨hy, ha⟩, hby, (mem_Iic.mp (P.bounded _ hy)).lt_of_ne
      (fun he' ↦ he (congrArg P.point he'))⟩
  obtain ⟨y, _, _, hy⟩ := hcut x
  have he (_ : ℕ) (b) (hb : b < x) : ∃ y ∈ P.patch x ∩ A, b < y ∧ y < x := by
    obtain ⟨y, hm, hg, hy⟩ := hcut b
    exact ⟨y, hm, by simpa [cut, hb] using hg, hy⟩
  obtain ⟨L, hl⟩ := cofinal_ladder x (bot_le.trans_lt hy) (fun _ ↦ P.patch x ∩ A) he
  exact ⟨L, range_subset_iff.mpr hl⟩

theorem ladders_iff : P.Catches ↔ P.Ladders := by
  refine ⟨fun h A ha ↦ ?_, P.catches_of_ladders⟩
  obtain ⟨x, hx⟩ := (P.accumulation_iff A).mpr (h A ha)
  obtain ⟨a, rfl⟩ := P.point.surjective x
  exact ⟨a, P.ladder_of_accumulation hx⟩

end TopologyByExample.OrdinalPatches.System
