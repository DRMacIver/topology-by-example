/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinRequests

/-!
# Moving omitted children to the retained sheet

The map changing the label preserves the code. In particular it
preserves membership in all the clopen blocks used by the schedule.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins

open Set TwinPatches BernsteinRecursion

variable (A : Set Code)

/-- Put a child on the lower sheet unless both points are to be retained. -/
def move (x : Point) : Point := by
  classical
  exact (x.1, if x.1 ∈ A then x.2 else false)

theorem move_mem (x : Point) : (move A x).2 = false ∨ (move A x).1 ∈ A := by
  by_cases h : x.1 ∈ A
  · exact Or.inr h
  exact Or.inl (ite_eq_right h)

theorem move_fixed {x : Point} (h : x.2 = false ∨ x.1 ∈ A) : move A x = x := by
  classical
  refine Prod.ext rfl ?_
  change (if x.1 ∈ A then x.2 else false) = x.2
  split
  · rfl
  exact (h.resolve_right ‹_›).symm

/-- Keep all the blocks and change only the labels. -/
def updated (q : Branch) : Branch where
  child i := move A (q.child i)
  block := q.block
  inside := q.inside
  clopen := q.clopen
  disjoint := q.disjoint

/-- Apply the change to each scheduled branch. -/
def assigned (a : Code) : Option Branch := (assignment a).map (updated A)

theorem assigned_some {a : Code} {r : Branch} (h : assigned A a = some r) :
    ∃ q, assignment a = some q ∧ r = updated A q := by
  cases he : assignment a with
  | none => simp [assigned, he] at h
  | some q =>
    refine ⟨q, rfl, ?_⟩
    simpa [assigned, he] using h.symm

theorem assigned_wf : WellFounded (Child (assigned A)) := by
  have hh (x : Point) (h : x.1 ∉ range apex) : Acc (Child (assigned A)) x := by
    constructor
    rintro y ⟨q, hq, -⟩
    obtain ⟨r, hr, -⟩ := assigned_some A hq
    obtain ⟨d, hd, -⟩ := assign_some hr
    exact (h ⟨d, hd.symm⟩).elim
  have ha (d : Index) : ∀ x : Point, x.1 = apex d → Acc (Child (assigned A)) x := by
    have wf : WellFounded ((· < ·) : Index → Index → Prop) := wellFounded_lt
    induction d using wf.induction with
    | h d ih =>
      intro x hx
      constructor
      rintro y ⟨q, hq, n, rfl⟩
      obtain ⟨r, hr, rfl⟩ := assigned_some A hq
      by_cases he : (r.child (x.2, n)).1 ∈ range apex
      · obtain ⟨e, he⟩ := he
        exact ih e (child_earlier ⟨r, hr, n, rfl⟩ hx he.symm) _ he.symm
      exact hh _ he
  constructor
  intro x
  by_cases hx : x.1 ∈ range apex
  · obtain ⟨d, hd⟩ := hx
    exact ha d x hd.symm
  exact hh x hx

/-- The schedule with every child retained. -/
def restricted : Forest where
  branch := assigned A
  valid := by
    intro a q h
    obtain ⟨r, hr, rfl⟩ := assigned_some A h
    have hv := scheduled.valid (a := a) hr
    exact ⟨hv.avoid, hv.shrink⟩
  wf := assigned_wf A

theorem restricted_free (d : Index) : (restricted A).branch (reserve d) = none := by
  change assigned A _ = _
  rw [assigned, assign_reserve]
  rfl

end TopologyByExample.IsolatedTwins
