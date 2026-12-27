/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchTargets
public import TopologyByExample.Spaces.FibrePatchForest

/-!
# Well-foundedness of the branch assignment

Every child with a branch of its own occurs at an earlier stage.
Unassigned points, including the dense sequence in the codes,
are terminal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Function TopologicalSpace BernsteinRecursion

variable (Y : Type) [TopologicalSpace Y] [FirstCountableTopology Y] [Countable Y] [Nontrivial Y]

/-- Use the assigned branch precisely at the addressed points. -/
def assignment (x : Point Y) : Option (Branch Y) := by
  classical
  exact if h : x ∈ range (active Y) then some (selected Y h.choose) else none

theorem assign_active (z : Address Y) : assignment Y (active Y z) = some (selected Y z) := by
  have h := mem_range_self (f := active Y) z
  rw [assignment, dite_eq_left h, active_inj Y h.choose_spec]

theorem assign_none {x : Point Y} (h : x ∉ range (active Y)) : assignment Y x = none := by
  rw [assignment, dite_eq_right h]

theorem assign_some {x : Point Y} {q : Branch Y} (h : assignment Y x = some q) :
    ∃ z, x = active Y z ∧ q = selected Y z := by
  unfold assignment at h
  split at h
  · rename_i hm
    exact ⟨hm.choose, hm.choose_spec.symm, (Option.some.inj h).symm⟩
  contradiction

theorem assign_reserved (d : Index) (y : Y) :
    assignment Y (placed Y d (.inr true), y) = none := by
  apply assign_none
  rintro ⟨⟨e, i⟩, h⟩
  have he := congrArg Prod.fst h
  obtain rfl : d = e := same_stage Y he.symm
  cases i with
  | inl b => exact (schedule Y d).1.apart b true he
  | inr => exact (schedule Y d).1.extra he

theorem child_earlier {d e : Index} {i j : Bool ⊕ Y}
    (h : Child (assignment Y) (active Y (e, j)) (active Y (d, i))) : e < d := by
  obtain ⟨q, hq, n, hn⟩ := h
  rw [assign_active] at hq
  obtain rfl := Option.some.inj hq
  cases i with
  | inl b =>
    exact earlier Y n _ b (congrArg Prod.fst (((selected_target Y d b).2 n).symm.trans hn.symm))
  | inr y =>
    obtain ⟨k, hk⟩ := (selected_aux Y d y).2 n
    exact ((missed Y e (position j)) ⟨k, congrArg Prod.fst (hk.symm.trans hn.symm)⟩).elim

theorem assignment_wf : WellFounded (Child (assignment Y)) := by
  have hh (x : Point Y) (h : x ∉ range (active Y)) : Acc (Child (assignment Y)) x := by
    constructor
    rintro y ⟨q, hq, -⟩
    rw [assign_none Y h] at hq
    contradiction
  have ha (d : Index) : ∀ i, Acc (Child (assignment Y)) (active Y (d, i)) := by
    have wf : WellFounded ((· < ·) : Index → Index → Prop) := wellFounded_lt
    induction d using wf.induction with
    | h d ih =>
      intro i
      constructor
      intro y hy
      by_cases he : y ∈ range (active Y)
      · obtain ⟨⟨e, j⟩, rfl⟩ := he
        exact ih e (child_earlier Y hy) j
      exact hh y he
  constructor
  intro x
  by_cases hx : x ∈ range (active Y)
  · obtain ⟨⟨d, i⟩, rfl⟩ := hx
    exact ha d i
  exact hh x hx

/-- The forest obtained by treating all jobs. -/
def scheduled : Forest Y where
  branch := assignment Y
  valid := by
    intro x q h
    obtain ⟨z, rfl, rfl⟩ := assign_some Y h
    exact selected_valid Y z
  wf := assignment_wf Y

end TopologyByExample.FibrePatches
