/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyUniformL.Guide

/-!
# Keeping the earlier levels finite

For each point β choose a set of earlier labels that almost contains
each of the guide sets up to β, yet meets each single level finitely.
This allows new positive decisions without destroying regularity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof

variable {a b : Stage} {D E : Set Label}

theorem SparseBelow.inter (h : SparseBelow a D) (g : SparseBelow b E) (hne : a ≠ b) :
    (D ∩ E).Finite := by
  rcases lt_or_gt_of_ne hne with hl | hl
  · exact (g.finite a hl).subset fun p hx ↦ ⟨hx.2, (show p.1 < a from h.below_cut
      hx.1).le⟩
  exact (h.finite b hl).subset
    fun p hx ↦ ⟨hx.1, (show p.1 < b from g.below_cut hx.2).le⟩

theorem SparseBelow.single (h : SparseBelow a D) (i : Stage) : (D ∩ level i).Finite := by
  by_cases hi : i < a
  · exact (h.finite i hi).subset fun p hp ↦
      ⟨hp.1, (show p.1 = i from hp.2).le⟩
  have he : D ∩ level i = ∅ := by
    apply eq_empty_of_forall_notMem
    rintro p ⟨hp, he⟩
    exact hi (lt_of_eq_of_lt (show p.1 = i from he).symm (h.below_cut hp))
  rw [he]
  exact finite_empty

theorem allowed_exists (U : ∀ a, Guide a) (b : Stage) :
    ∃ A : Set Label, (∀ i, (A ∩ level i).Finite) ∧
      ∀ a ≤ b, ((U a).extra \ A).Finite := by
  obtain ⟨m, hm⟩ := numbering _ (countable_Iic b)
  let A : Set Label := {p | ∃ a ≤ b, p ∈ (U a).extra ∧ m a ≤ m p.1}
  refine ⟨A, fun i ↦ ?_, fun a ha ↦ ?_⟩
  · refine ((hm (m i)).biUnion fun a _ ↦ (U a).sparse.single i).subset ?_
    rintro p ⟨⟨a, ha, hp, he⟩, hpi⟩
    rw [show p.1 = i from hpi] at he
    exact mem_iUnion₂.mpr ⟨a, ⟨ha, he⟩, hp, hpi⟩
  refine ((hm (m a)).biUnion fun i _ ↦ (U a).sparse.single i).subset ?_
  rintro p ⟨hp, hn⟩
  have hb : p.1 ≤ b := (show p.1 < a from (U a).sparse.below_cut hp).le.trans ha
  have hl : m p.1 ≤ m a := le_of_not_gt fun he ↦ hn ⟨a, ha, hp, he.le⟩
  exact mem_iUnion₂.mpr ⟨p.1, ⟨hb, hl⟩, hp, rfl⟩

/-- The fixed data used throughout the recursion. -/
structure Rules where
  /-- A list of possible answers at each cut. -/
  guide : ∀ a, Guide a
  correct : ∀ F, ∃ a, Represents (guide a) F
  /-- Extra incidences permitted below a given height. -/
  allowed : Stage → Set Label
  few : ∀ b i, (allowed b ∩ level i).Finite
  enough : ∀ b a, a ≤ b → ((guide a).extra \ allowed b).Finite
  /-- Stage at which a label is first tested. -/
  index : Stage → Label → ℕ
  bounded : ∀ b n, {p ∈ below b | index b p ≤ n}.Finite

theorem rules (h : DiamondOn (Set.univ : Set Stage)) : Nonempty Rules := by
  obtain ⟨U, hu⟩ := guides h
  choose A ha he using allowed_exists U
  choose n hn using fun b ↦ numbering _ (below_countable b)
  exact ⟨⟨U, hu, A, ha, he, n, hn⟩⟩

namespace Rules

variable (u : Rules)

/-- The finite test for an old label at the new point. -/
def test (p : Label) := {q ∈ below p.1 | u.index p.1 q ≤ p.2}

theorem test_finite (p : Label) : (u.test p).Finite := u.bounded _ _

theorem directed {i j : ℕ} (h : i ≤ j) : u.test (a, i) ⊆ u.test (a, j) :=
  fun _ hx ↦ ⟨hx.1, le_trans hx.2 h⟩

end Rules

end TopologyByExample.WeaklyUniformL
