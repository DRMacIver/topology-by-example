/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchForest
public import TopologyByExample.Spaces.TwinPatchApex

/-!
# Attaching branches to the request apices

Only uncountable targets call for a branch. The choice of the
apex ensures every active child comes from a strictly earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set BernsteinRecursion

/-- Use the thinned branch at each uncountable target. -/
def selected (d : Index) : Option Branch := by
  classical
  exact if h : ¬(listing d).target.Countable then
      some (Branch.exists_branch (apex_mem h) (fresh d)).choose
    else none

theorem selected_spec {d : Index} {q : Branch} (h : selected d = some q) :
    q.At (apex d) ∧ q.Realises (listing d) := by
  unfold selected at h
  split at h
  · rename_i hc
    obtain rfl := Option.some.inj h
    exact (Branch.exists_branch (apex_mem hc) (fresh d)).choose_spec
  contradiction

/-- Codes outside the range of the apices receive no branch. -/
def assignment (a : Code) : Option Branch := by
  classical
  exact if h : a ∈ range apex then selected h.choose else none

theorem assign_apex (d : Index) : assignment (apex d) = selected d := by
  have h : apex d ∈ range apex := mem_range_self _
  rw [assignment, dite_eq_left h, apex_injective h.choose_spec]

theorem assign_reserve (d : Index) : assignment (reserve d) = none := by
  rw [assignment, dite_eq_right (reserve_not_apex d)]

theorem assign_some {a : Code} {q : Branch} (h : assignment a = some q) :
    ∃ d, a = apex d ∧ selected d = some q := by
  unfold assignment at h
  split at h
  · rename_i hm
    exact ⟨hm.choose, hm.choose_spec.symm, h⟩
  contradiction

theorem assign_realises {d : Index} (h : ¬(listing d).target.Countable) :
    ∃ q, assignment (apex d) = some q ∧ q.Realises (listing d) := by
  rw [assign_apex, selected, dite_eq_left h]
  exact ⟨_, rfl, (Branch.exists_branch (apex_mem h) (fresh d)).choose_spec.2⟩

theorem child_earlier {x y : Point} {d e : Index} (h : Child assignment y x)
    (hx : x.1 = apex d) (hy : y.1 = apex e) : e < d := by
  obtain ⟨q, hq, n, rfl⟩ := h
  rw [hx, assign_apex] at hq
  obtain ⟨t, ht⟩ := (selected_spec hq).2
  obtain ⟨k, i, -, hi, -⟩ := ht x.2
  exact earlier (d := d) (k n) (i n) ((congrArg Prod.fst (hi n)).trans hy)

theorem assignment_wf : WellFounded (Child assignment) := by
  have hh (x : Point) (h : x.1 ∉ range apex) : Acc (Child assignment) x := by
    constructor
    rintro y ⟨q, hq, -⟩
    obtain ⟨d, hd, -⟩ := assign_some hq
    exact (h ⟨d, hd.symm⟩).elim
  have ha (d : Index) : ∀ x : Point, x.1 = apex d → Acc (Child assignment) x := by
    have wf : WellFounded ((· < ·) : Index → Index → Prop) := wellFounded_lt
    induction d using wf.induction with
    | h d ih =>
      intro x hx
      constructor
      intro y hy
      by_cases he : y.1 ∈ range apex
      · obtain ⟨e, he⟩ := he
        exact ih e (child_earlier hy hx he.symm) y he.symm
      exact hh y he
  constructor
  intro x
  by_cases hx : x.1 ∈ range apex
  · obtain ⟨d, hd⟩ := hx
    exact ha d x hd.symm
  exact hh x hx

/-- The forest obtained by treating every request. -/
def scheduled : Forest where
  branch := assignment
  valid := by
    intro a q h
    obtain ⟨d, rfl, hd⟩ := assign_some h
    exact (selected_spec hd).1
  wf := assignment_wf

end TopologyByExample.TwinPatches
