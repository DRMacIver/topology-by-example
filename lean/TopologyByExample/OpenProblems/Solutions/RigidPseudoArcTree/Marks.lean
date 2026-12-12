/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.RigidPseudoArcTree.Schedule
public import TopologyByExample.OpenProblems.Solutions.RigidPseudoArcTree.Stages

/-!
# Marked points and their attachment counts in the tree of pseudo-arcs

Every marked point is identified by its highest nonzero coordinate and its
parameter on that copy of the pseudo-arc. The finite block of children assigned
to the mark is exactly the set of later copies attached there. The collection
of marks is dense in the full countable product model.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Function Set Topology

namespace TopologyByExample.RigidPseudoArcTree.Schedule

open RigidPseudoArcTree

/-- The concrete tree of pseudo-arcs from the attachment schedule. -/
abbrev Space := Attached base parent attachment

/-- The `k`-th mark on the copy at coordinate `i`. -/
def markPoint (i k : ℕ) : Space := stagePiece parent_lt base attachment i (marks k)

/-- Distinct pairs of a copy and a mark give distinct points of the tree. -/
theorem injective_markPoint : Injective (fun p : ℕ × ℕ ↦ markPoint p.1 p.2) := by
  rintro ⟨i, k⟩ ⟨j, l⟩ h
  have hij : i = j := stagePiece_index_eq parent_lt (marks_ne_base k) (marks_ne_base l) h
  subst j
  exact Prod.ext rfl (injective_marks (stagePiece_injective parent_lt i h))

/-- The marked points are dense in the concrete tree. -/
theorem denseRange_markPoint : DenseRange (fun p : ℕ × ℕ ↦ markPoint p.1 p.2) := by
  have hd := dense_iUnion_range_marks (continuous_stagePiece (o := base)
    (attachment := attachment) parent_lt) denseRange_marks
    (dense_iUnion_stagePiece parent_lt (fun n _ ↦ attachment_ne_base n))
  refine hd.mono ?_
  rintro p hp
  obtain ⟨i, ⟨k, rfl⟩⟩ := mem_iUnion.mp hp
  exact ⟨(i, k), rfl⟩

/-- A nonroot piece is attached at a marked point exactly when its parent and mark match. -/
theorem stagePieceBase_eq_mark_iff {n i k : ℕ} (hn : n ≠ 0) :
    stagePiece parent_lt base attachment n base = markPoint i k ↔
      parent n = i ∧ attachment n = marks k := by
  rw [stagePiece_base parent_lt hn, markPoint]
  constructor
  · intro h
    have hp : parent n = i :=
      stagePiece_index_eq parent_lt (attachment_ne_base n) (marks_ne_base k) h
    exact ⟨hp, stagePiece_injective parent_lt i (by simpa only [hp] using h)⟩
  · rintro ⟨hp, ha⟩
    rw [hp, ha]

/-- At its cutoff, a marked point is present and all its direct attachments already occur. -/
theorem mark_mem_cutoff (i k : ℕ) : markPoint i k ∈ finiteStage (cutoff i k) := by
  have hi : i < cutoff i k :=
    (Nat.left_le_pair i k).trans_lt ((Nat.lt_succ_self _).trans (lt_start _))
  intro j hj
  exact stagePiece_mem parent_lt i (marks k) j (hi.trans_le hj)

open Classical in
/-- Exactly the prescribed number of nonroot pieces attach at the given mark before its cutoff. -/
theorem card_attachments_before_cutoff (i k : ℕ) :
    ((Finset.Ioo 0 (cutoff i k)).filter fun n ↦
      stagePiece parent_lt base attachment n base = markPoint i k).card = Nat.pair i k + 1 := by
  let S := (Finset.Ioo 0 (cutoff i k)).filter fun n ↦
    stagePiece parent_lt base attachment n base = markPoint i k
  let e : {n : ℕ // n ≠ 0 ∧ parent n = i ∧ attachment n = marks k} ≃ S :=
    Equiv.subtypeEquivRight fun n ↦ by
      rw [Finset.mem_filter, Finset.mem_Ioo]
      constructor
      · rintro ⟨hn, hp, ha⟩
        exact ⟨⟨Nat.pos_of_ne_zero hn, child_lt_cutoff hn hp ha⟩,
          (stagePieceBase_eq_mark_iff hn).2 ⟨hp, ha⟩⟩
      · rintro ⟨⟨hn, _⟩, he⟩
        exact ⟨hn.ne', (stagePieceBase_eq_mark_iff hn.ne').1 he⟩
  simpa only [Fintype.card_coe, Fintype.card_fin] using
    (Fintype.card_congr ((childEquiv i k).trans e)).symm

open Classical in
/-- Every mark has a positive finite stage containing all its attachments, with a count
depending injectively on the pair of indices. -/
theorem exists_stage_mark_count (i k : ℕ) :
    ∃ N > 0, markPoint i k ∈ finiteStage N ∧
      (∀ n ≥ N, stagePiece parent_lt base attachment n base ≠ markPoint i k) ∧
      ((Finset.Ioo 0 N).filter fun n ↦
        stagePiece parent_lt base attachment n base = markPoint i k).card = Nat.pair i k + 1 := by
  have hN : 0 < cutoff i k := (Nat.zero_le _).trans_lt (lt_start _)
  refine ⟨cutoff i k, hN, mark_mem_cutoff i k, ?_, card_attachments_before_cutoff i k⟩
  intro n hn he
  have hn' : n ≠ 0 := (hN.trans_le hn).ne'
  obtain ⟨hp, ha⟩ := (stagePieceBase_eq_mark_iff hn').1 he
  exact (child_lt_cutoff hn' hp ha).not_ge hn

end TopologyByExample.RigidPseudoArcTree.Schedule
