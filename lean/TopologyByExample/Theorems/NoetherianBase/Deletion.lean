/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.FirstSequence
public import TopologyByExample.Theorems.NoetherianBase.Labels

/-!
# Deleting one marker prevents infinite ascents

In any increasing family of modified sets, the position of the chosen sequence
cannot increase. Once it is fixed the deletion index cannot increase either.
With both fixed, comparable sets have the same colour and their inclusion is
precisely that of the original sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X I : Type} [TopologicalSpace X] {Y : Set X} {F : Set (Set X)}

/-- The parameters of a deletion. -/
structure Choice (Y : Set X) where
  /-- Original set. -/
  base : Set X
  /-- Disjoint sequence. -/
  seq : PatchSeq Y
  /-- Position of the deleted marker. -/
  idx : ℕ

/-- Choices from a family using its earliest eventually contained sequences. -/
def choices (Y : Set X) (F : Set (Set X)) : Set (Choice Y) :=
  {a | a.base ∈ F ∧ First a.seq a.idx a.base}

namespace Markers

variable (M : Markers Y I) (c : Set X → I)

/-- Remove the marker recording the colour of the original set. -/
def delete (a : Choice Y) : Set X := a.base \ M.hole (a.seq.val a.idx) (c a.base)

theorem noetherian_delete (hn : ∀ i, Noetherian {A ∈ F | c A = i}) :
    Noetherian (M.delete c '' choices Y F) := by
  apply Noetherian.by_label WellOrderingRel.isWellOrder.wf Choice.seq
  · exact fun _ ha _ hb h ↦ ha.2.compare hb.2 h
  intro s
  apply Noetherian.by_label wellFounded_lt Choice.idx
  · intro a ha b hb hl
    have he : b.seq = a.seq := hb.2.trans ha.2.symm
    unfold delete at hl
    rw [he] at hl
    exact ha.1.2.index hl
  intro n
  apply Noetherian.by_equal_label (fun a ↦ c a.base)
  · intro a ha b hb hl
    have he : b.seq = a.seq := hb.1.2.trans ha.1.2.symm
    have he' : b.idx = a.idx := hb.2.trans ha.2.symm
    unfold delete at hl
    rw [he, he'] at hl
    exact M.color_eq (ha.1.1.2.1 _ le_rfl) hl
  intro i
  apply Noetherian.transfer (g := Choice.base)
  · apply (hn i).subfamily
    rintro _ ⟨a, ha, rfl⟩
    exact ⟨ha.1.1.1.1, ha.2⟩
  · intro a ha b hb
    have he : a.seq = b.seq := ha.1.1.2.trans hb.1.1.2.symm
    have he' : a.idx = b.idx := ha.1.2.trans hb.1.2.symm
    have hc : c a.base = c b.base := ha.2.trans hb.2.symm
    unfold delete
    rw [he, he', hc]
    exact M.remove_iff (hb.1.1.1.2.1 _ le_rfl)

/-- Two consecutive choices cover the entire original set. -/
theorem covered {A : Set X} (ha : A ∈ F) {s : PatchSeq Y} {n : ℕ} (hf : First s n A)
    {x : X} (hx : x ∈ A) : ∃ B ∈ M.delete c '' choices Y F, x ∈ B ∧ B ⊆ A := by
  by_cases h : x ∈ M.hole (s.val n) (c A)
  · have ht : x ∉ M.hole (s.val (n + 1)) (c A) :=
      fun ht ↦ disjoint_left.mp (s.property (Nat.ne_of_lt (Nat.lt_succ_self n)))
        (M.inside _ _ h) (M.inside _ _ ht)
    exact ⟨_, ⟨⟨A, s, n + 1⟩, ⟨ha, hf.succ⟩, rfl⟩, ⟨hx, ht⟩, sdiff_subset⟩
  · exact ⟨_, ⟨⟨A, s, n⟩, ⟨ha, hf⟩, rfl⟩, ⟨hx, h⟩, sdiff_subset⟩

end Markers

end TopologyByExample.NoetherianBase
