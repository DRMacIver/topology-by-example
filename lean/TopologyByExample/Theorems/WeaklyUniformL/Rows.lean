/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyUniformL.Lower

/-!
# Transfinite recursion of incidence sets

At a point use just the earlier rows to choose its lower part. Add the
entire level of that point so its own neighbourhoods form a decreasing
sequence indexed by the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof

namespace Rules

/-- The visits for a particular row. -/
def schedule (b : Stage) : Agenda b := (agenda b).some

variable (u : Rules) {a b : Stage}

/-- Recursively constructed incidence rows. -/
def row : Rows :=
  wellFounded_lt.fix (C := fun _ : Stage ↦ Set Label)
    fun b earlier ↦ level b ∪ (schedule b).lower u
      (fun i ↦ if h : i < b then earlier i h else ∅)

/-- Only earlier rows are used when constructing a row. -/
def previous (b : Stage) : Rows := fun i ↦ if i < b then u.row i else ∅

theorem old (ha : a < b) : u.previous b a = u.row a := ite_eq_left ha

/-- The part of the incidence row found by the sequence of finite visits. -/
def initial (b : Stage) := (schedule b).lower u (u.previous b)

theorem row_eq (b : Stage) : u.row b = level b ∪ u.initial b := by
  have he : (fun i ↦ if _ : i < b then u.row i else ∅) = u.previous b := by
    funext i
    simp only [dite_eq_ite, previous]
  conv => lhs; rw [row, WellFounded.fix_eq]
  exact congrArg (fun f ↦ level b ∪ (schedule b).lower u f) he

theorem own (b : Stage) : level b ⊆ u.row b := by
  rw [row_eq]
  exact subset_union_left

theorem initial_subset (b : Stage) : u.initial b ⊆ u.row b := by
  rw [row_eq]
  exact subset_union_right

theorem initial_before (b : Stage) : u.initial b ⊆ below b :=
  (schedule b).lower_subset u _

theorem row_bound (b : Stage) : u.row b ⊆ through b := by
  rw [row_eq]
  rintro p (h | h)
  · exact (show p.1 = b from h).le
  exact (show p.1 < b from u.initial_before b h).le

theorem earlier {p : Label} (h : p ∈ u.row b) (hp : p.1 < b) : p ∈ u.initial b := by
  rw [row_eq] at h
  exact h.resolve_left fun he ↦ hp.ne he

theorem pair_finite (ha : a < b) : (u.row b ∩ u.row a).Finite := by
  have h := (schedule b).finite_row u (u.previous b) ha
  rw [u.old ha] at h
  exact h.subset fun p hp ↦ ⟨u.earlier hp.1 (lt_of_le_of_lt (u.row_bound a hp.2) ha), hp.2⟩

theorem finite_level (ha : a < b) : (u.row b ∩ level a).Finite :=
  (u.pair_finite ha).subset (inter_subset_inter_right _ (u.own a))

theorem row_extra (b a : Stage) : (u.row b ∩ (u.guide a).extra).Finite := by
  rcases lt_or_ge b a with h | h
  · exact ((u.guide a).sparse.finite b h).subset fun _ hp ↦ ⟨hp.2, u.row_bound b hp.1⟩
  have h₁ := (u.guide a).sparse.single b
  have h₂ := (schedule b).finite_extra u (u.previous b) h
  rw [row_eq, union_inter_distrib_right, inter_comm (level b)]
  exact h₁.union h₂

theorem lift_valid {s : Set Label} (hs : s ⊆ below b) (h : u.Valid (u.previous b) s) :
    u.Valid u.row s :=
  h.changeRows fun _ hp ↦ u.old (hs hp)

theorem initial_valid (b : Stage) : u.Valid u.row (u.initial b) :=
  u.lift_valid (u.initial_before b) ((schedule b).valid u _)

end Rules

end TopologyByExample.WeaklyUniformL
