/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionHereditary

/-!
# Closed discrete subspaces from gaps on the right

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

/-- An ordinary set with a right gap at every real number. -/
def RightGaps (A : Set ℝ) : Prop := ∀ x, Aᶜ ∈ 𝓝[>] x

namespace RightGaps

variable {A B : Set ℝ}

theorem mono (h : RightGaps A) (he : B ⊆ A) : RightGaps B :=
  fun x ↦ mem_of_superset (h x) (compl_subset_compl.mpr he)

theorem union (h : RightGaps A) (h' : RightGaps B) : RightGaps (A ∪ B) := by
  intro x
  rw [compl_union]
  exact inter_mem (h x) (h' x)

theorem singleton (r : ℝ) : RightGaps {r} := by
  intro x
  rcases lt_or_ge x r with h | h
  · exact mem_nhdsGT_iff_exists_Ioo_subset.mpr
      ⟨r, h, fun _ hy ↦ show _ ≠ r from hy.2.ne⟩
  exact mem_of_superset self_mem_nhdsWithin fun _ hy ↦ show _ ≠ r from (h.trans_lt hy).ne'

theorem countable (h : RightGaps A) : A.Countable := by
  apply (endpoints_countable A).mono
  intro x hx
  obtain ⟨b, hb, hs⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp (h x)
  exact ⟨hx, b, hb, fun y hy ht ↦ le_of_not_gt fun h' ↦ hs ⟨ht, h'⟩ hy⟩

theorem closure_gaps (h : RightGaps A) : RightGaps (closure A) := by
  intro x
  obtain ⟨b, hb, hs⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp (h x)
  refine mem_nhdsGT_iff_exists_Ioo_subset.mpr ⟨b, hb, ?_⟩
  intro y hy hm
  obtain ⟨_, hp, he⟩ := mem_closure_iff.mp hm _ isOpen_Ioo hy
  exact hs hp he

/-- Such a set and all its subsets are closed in the refined topology. -/
theorem closed (h : RightGaps A) (I : Rule) :
    IsClosed ((val : Line I → ℝ) ⁻¹' A) := by
  apply isOpen_compl_iff.mp
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨b, hb, hs⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp (h x.val)
  have hf : Hole I x.val (closure A ∩ Iio x.val) := by
    refine ⟨I.countable (h.closure_gaps.countable.mono inter_subset_left),
      inter_subset_right, ?_⟩
    rw [show insert x.val (closure A ∩ Iio x.val) =
      insert x.val (closure A ∩ Iic x.val) by
        ext y; simp; grind]
    rw [insert_eq]
    exact isClosed_singleton.union (isClosed_closure.inter isClosed_Iic)
  refine mem_of_superset ((basic isOpen_Iio hf).mem_nhds
    (show x ∈ val ⁻¹' (Iio b \ (closure A ∩ Iio x.val)) from ⟨hb, hf.avoids⟩)) ?_
  rintro y ⟨hy, hn⟩ he
  rcases lt_trichotomy y.val x.val with lt | eq | gt
  · exact hn ⟨subset_closure he, lt⟩
  · exact hx (show x.val ∈ A from eq ▸ (show y.val ∈ A from he))
  exact hs ⟨gt, hy⟩ he

end RightGaps

end TopologyByExample.LeftDeletion.Line
