/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyUniformL.Visit

/-!
# The lower part of a row

Each earlier row meets the union of the finite approximations in a finite
set. For a sparse set there is at most one exceptional visit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof

namespace Rules

namespace Agenda

variable {a b : Stage} (l : Agenda b) (u : Rules) (r : Rows)

/-- Incidences at the new point with basic sets from earlier levels. -/
def lower : Set Label := ⋃ n, l.state u r n

theorem state_subset (n : ℕ) : l.state u r n ⊆ l.lower u r := subset_iUnion _ n

theorem lower_subset : l.lower u r ⊆ below b :=
  iUnion_subset fun n ↦ (l.state_spec u r n).2.1

theorem valid : u.Valid r (l.lower u r) :=
  Valid.limit (l.increases u r) fun n ↦ (l.state_spec u r n).2.2

theorem covers {s : Set Label} (hs : s.Finite) (h : s ⊆ l.lower u r) :
    ∃ n, s ⊆ l.state u r n := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨0, empty_subset _⟩
  | @insert p s _ _ ih =>
    obtain ⟨h₁, h₂⟩ := insert_subset_iff.mp h
    obtain ⟨n, hn⟩ := ih h₂
    obtain ⟨m, hm⟩ := mem_iUnion.mp h₁
    exact ⟨max n m, insert_subset_iff.mpr ⟨l.increases u r (le_max_right _ _) hm,
      hn.trans (l.increases u r (le_max_left _ _))⟩⟩

theorem finite_inter {s : Set Label} (m : ℕ)
    (h : ∀ n ≥ m, ∀ p ∈ l.state u r (n + 1), p ∉ l.state u r n → p ∉ s) :
    (l.lower u r ∩ s).Finite := by
  refine (l.state_spec u r m).1.subset ?_
  rintro p ⟨hp, hs⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hp
  induction n with
  | zero => exact l.increases u r (Nat.zero_le m) hn
  | succ n ih =>
    rcases le_or_gt m n with hmn | hmn
    · exact ih (by_contra fun h' ↦ h n hmn p hn h' hs)
    exact l.increases u r hmn hn

theorem finite_row (ha : a < b) : (l.lower u r ∩ r a).Finite := by
  apply l.finite_inter u r (l.number a)
  intro n hn p hp hq hs
  exact (l.new_mem u r hp hq).1 (l.ban_row u r n ha hn hs)

theorem finite_extra (ha : a ≤ b) :
    (l.lower u r ∩ (u.guide a).extra).Finite := by
  obtain ⟨m, hm⟩ : ∃ m, ∀ n ≥ m, ¬u.Hit a (l.state u r n) →
      ¬u.Hit a (l.state u r (n + 1)) := by
    by_cases he : ∃ m, u.Hit a (l.state u r m)
    · obtain ⟨m, hm⟩ := he
      exact ⟨m, fun _ hn h ↦ (h (hm.mono (l.increases u r hn))).elim⟩
    exact ⟨0, fun n _ _ h ↦ he ⟨n + 1, h⟩⟩
  apply l.finite_inter u r (max m (l.number a))
  intro n hn p hp hq hs
  obtain ⟨hban, hno, hh⟩ := l.new_mem u r hp hq
  obtain ⟨hmn, han⟩ := max_le_iff.mp hn
  by_cases he : l.visit n = a
  · rw [he] at hno hh
    exact hm n hmn hno hh
  exact hban (l.ban_extra u r n ha han (Ne.symm he) hs)

end Agenda

end Rules

end TopologyByExample.WeaklyUniformL
