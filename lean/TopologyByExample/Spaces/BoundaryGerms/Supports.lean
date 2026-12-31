/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Reserve

/-!
# Countable patches on the Cantor set

Split the complement of each chosen site into the clopen
sets specified by the first differing bit. On each such set
reuse one earlier patch, or use the empty set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Assignment

open PiNat

variable (D : Assignment)

/-- The rank at a site is the ordinal of its request. Other points
receive rank zero. -/
def rank : Bits → OmegaOne :=
  extend D.site (fun a ↦ a.2.1) (fun _ ↦ ⊥)

theorem rank_site (a : Request) : D.rank (D.site a) = a.2.1 :=
  D.unique.extend_apply _ _ _

/-- One point comes before another if its rank is smaller. -/
def earlier (y x : Bits) := D.rank y < D.rank x

theorem wf : WellFounded D.earlier :=
  wellFounded_lt.onFun (f := D.rank)

/-- The candidate predecessors for a shell are earlier sites or
ordinary points of the requested sequence in that shell. -/
def candidate (x : Bits) (n : ℕ) (y : Bits) : Prop :=
  D.earlier y x ∧ y ≠ x ∧ firstDiff y x = n ∧
    ∃ a, D.site a = x ∧ y ∈ range a.1.val

open Classical in
/-- Build the patch at a point from the patches at earlier points, one shell at a time. -/
def combine (x : Bits) (prev : ∀ y, D.earlier y x → Set Bits) : Set Bits :=
  {z | if z = x then True
       else if h : ∃ y, D.candidate x (firstDiff z x) y then
         z ∈ prev h.choose h.choose_spec.1
       else False}

/-- The patch at a point. -/
def patch : Bits → Set Bits :=
  D.wf.fix D.combine

open Classical in
/-- The earlier patch reused on a shell around a point, or the empty set. -/
def branch (x : Bits) (n : ℕ) : Set Bits :=
  if h : ∃ y, D.candidate x n y then D.patch h.choose else ∅

open Classical in
theorem mem (x z : Bits) :
    z ∈ D.patch x ↔ if z = x then True else z ∈ D.branch x (firstDiff z x) := by
  have h : D.patch x = D.combine x (fun y _ ↦ D.patch y) := D.wf.fix_eq D.combine x
  rw [h]
  unfold combine branch
  simp only [mem_ofPred_eq]
  split_ifs <;> simp

theorem own (x : Bits) : x ∈ D.patch x := by
  rw [D.mem, ite_eq_left rfl]
  trivial

theorem pick {x : Bits} {n : ℕ} (h : ∃ y, D.candidate x n y) :
    ∃ y, D.candidate x n y ∧ D.branch x n = D.patch y :=
  ⟨h.choose, h.choose_spec, dite_eq_left h⟩

theorem empty {x : Bits} {n : ℕ} (h : ¬∃ y, D.candidate x n y) : D.branch x n = ∅ :=
  dite_eq_right h

theorem singleton (x : Bits) : D.patch (D.spare x) = {D.spare x} := by
  apply eq_singleton_iff_unique_mem.mpr
  refine ⟨D.own _, fun y hy ↦ ?_⟩
  by_contra h
  rw [D.mem, ite_eq_right h, D.empty] at hy
  · exact hy
  rintro ⟨z, -, -, -, a, ha, -⟩
  exact D.unused x ⟨a, ha⟩

theorem countable (x : Bits) : (D.patch x).Countable := by
  induction x using D.wf.induction
  rename_i x ih
  have h (n) : (D.branch x n).Countable := by
    by_cases he : ∃ y, D.candidate x n y
    · obtain ⟨y, hy, hb⟩ := D.pick he
      rw [hb]
      exact ih y hy.1
    rw [D.empty he]
    exact countable_empty
  apply ((countable_iUnion h).insert x).mono
  intro y hy
  by_cases he : y = x
  · exact .inl he
  rw [D.mem, ite_eq_right he] at hy
  exact .inr (mem_iUnion.mpr ⟨_, hy⟩)

end Assignment

end TopologyByExample.BoundaryGerms
