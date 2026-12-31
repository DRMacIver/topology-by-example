/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplitLuzin.Topology
public import TopologyByExample.Theorems.ClosedRetracts
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Clopen cuts and closed countable sets in the split refinement

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

variable {S : Set ℝ}

/-- Cut the ordered set exactly between the twins over a. -/
def lower (a : ℝ) := {x : Twin S |
  x.label.val < a ∨ (x.label.val = a ∧ x.side = false)}

theorem lower_open (a : ℝ) : IsOpen (lower (S := S) a) := by
  apply open_iff.mpr
  intro x hx
  rcases hx with h | ⟨h, hs⟩
  · refine ⟨{y | y.val < a}, ∅, isOpen_lt continuous_subtypeVal continuous_const,
      h, countable_empty, ?_⟩
    rintro y (rfl | ⟨hy, -, -⟩)
    · exact .inl h
    exact .inl hy
  refine ⟨univ, ∅, isOpen_univ, mem_univ _, countable_empty, ?_⟩
  rintro y (rfl | ⟨-, hi, -⟩)
  · exact .inr ⟨h, hs⟩
  left
  simpa [cone, hs, h] using hi

theorem lower_closed (a : ℝ) : IsClosed (lower (S := S) a) := by
  apply isOpen_compl_iff.mp
  apply open_iff.mpr
  intro x hx
  rcases lt_trichotomy x.label.val a with h | h | h
  · exact (hx (.inl h)).elim
  · have he : x.label.val = a := h
    have hs : x.side = true := Bool.eq_true_of_not_eq_false fun hf ↦ hx (.inr ⟨he, hf⟩)
    refine ⟨univ, ∅, isOpen_univ, mem_univ _, countable_empty, ?_⟩
    rintro y (rfl | ⟨-, hi, -⟩)
    · exact hx
    have hh : a < y.label.val := by simpa [cone, hs, he] using hi
    rintro (hl | ⟨hy, -⟩)
    · exact hh.not_gt hl
    · exact hh.ne hy.symm
  refine ⟨{y | a < y.val}, ∅, isOpen_lt continuous_const continuous_subtypeVal,
    h, countable_empty, ?_⟩
  rintro y (rfl | ⟨hy, -, -⟩)
  · exact hx
  change a < y.label.val at hy
  rintro (hl | ⟨he, -⟩)
  · exact hy.not_gt hl
  exact hy.ne he.symm

theorem cut (a : ℝ) : IsClopen (lower (S := S) a) := ⟨lower_closed a, lower_open a⟩

/-- The split cuts separate every pair of points, even with the
deletion refinement in force. -/
theorem separated : TotallySeparatedSpace (Twin S) := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr ?_
  rintro ⟨a, u⟩ ⟨b, v⟩ h
  rcases lt_trichotomy a.val b.val with ht | he | ht
  · obtain ⟨r, har, hrb⟩ := exists_between ht
    refine ⟨_, cut r, .inl har, ?_⟩
    rintro (hh | ⟨he, -⟩)
    · exact hrb.not_gt hh
    exact hrb.ne he.symm
  · obtain rfl : a = b := Subtype.ext he
    cases u <;> cases v
    · exact (h rfl).elim
    · exact ⟨_, cut a.val, .inr ⟨rfl, rfl⟩, by simp [lower]⟩
    · exact ⟨_, (cut a.val).compl, by simp [lower], by simp [lower]⟩
    · exact (h rfl).elim
  obtain ⟨r, hbr, hra⟩ := exists_between ht
  refine ⟨_, (cut r).compl, ?_, fun hn ↦ hn (.inl hbr)⟩
  rintro (hh | ⟨he, -⟩)
  · exact hra.not_gt hh
  exact hra.ne he.symm

/-- Removing all labels of a countable set leaves both directions
available at every remaining point. -/
theorem countable_closed : CountableSetsClosed (Twin S) := by
  constructor
  intro A ha
  refine isOpen_compl_iff.mp (open_iff.mpr fun x hx ↦
    ⟨univ, _, isOpen_univ, mem_univ _, ha.image Twin.label, ?_⟩)
  rintro _ (rfl | ⟨-, -, hn⟩)
  · exact hx
  exact fun h ↦ hn (mem_image_of_mem _ h)

end TopologyByExample.SplitLuzin
