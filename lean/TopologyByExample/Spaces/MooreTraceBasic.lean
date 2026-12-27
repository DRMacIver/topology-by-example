/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceRules
public import Mathlib.Topology.Bases

/-!
# Extensions by a countable set of isolated points

For a represented base, add one isolated point per integer. Lift
a basic open set by attaching all but finitely many points of its
integer trace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set TopologicalSpace

/-- An open base equipped with a representation by integer traces. -/
structure Data (X : Type) [TopologicalSpace X] where
  /-- The chosen base. -/
  base : Set (Set X)
  /-- Every open neighbourhood contains a basic neighbourhood. -/
  basis : IsTopologicalBasis base
  /-- The integer trace attached to each basic open set. -/
  trace : base → Set ℕ
  /-- The trace conditions for finite covers and disjointness. -/
  valid : Traces (fun i : base ↦ i.val) trace

namespace Data

variable {X : Type} [TopologicalSpace X] (M : Data X)

/-- The original points and the added isolated integers. -/
inductive Space (M : Data X)
  | old : X → Space M
  | added : ℕ → Space M

open Space

/-- A basic neighbourhood obtained by trimming an integer trace. -/
def patch (i : M.base) (k : ℕ) : Set M.Space :=
  {p | match p with
    | old x => x ∈ i.val
    | added n => n ∈ M.trace i ∧ k ≤ n}

variable {M} {x : X} {i j : M.base} {k m : ℕ}

@[simp] theorem old_patch : old x ∈ M.patch i k ↔ x ∈ i.val := Iff.rfl

@[simp] theorem added_patch : added m ∈ M.patch i k ↔ m ∈ M.trace i ∧ k ≤ m := Iff.rfl

theorem patch_mono (h : k ≤ m) : M.patch i m ⊆ M.patch i k := by
  rintro (x | n) hp
  · exact old_patch.mpr (old_patch.mp hp)
  exact added_patch.mpr ⟨hp.1, h.trans hp.2⟩

theorem patch_inside (h : i.val ⊆ j.val) (k : ℕ) :
    ∃ m, M.patch i m ⊆ M.patch j k := by
  obtain ⟨l, hl⟩ := Filter.eventually_atTop.mp (M.valid.inclusion (i := i) (j := j) h)
  refine ⟨max k l, ?_⟩
  rintro (x | n) hp
  · exact h (old_patch.mp hp)
  obtain ⟨hn, h'⟩ := added_patch.mp hp
  exact ⟨hl _ ((le_max_right _ _).trans h') hn, (le_max_left _ _).trans h'⟩

theorem patch_apart (h : Disjoint i.val j.val) :
    ∃ m, Disjoint (M.patch i m) (M.patch j 0) := by
  obtain ⟨l, hl⟩ := Filter.eventually_atTop.mp (M.valid.apart (i := i) (j := j) h)
  refine ⟨l, disjoint_left.mpr ?_⟩
  rintro (x | n) hp hq
  · exact disjoint_left.mp h (old_patch.mp hp) (old_patch.mp hq)
  exact hl _ hp.2 hp.1 hq.1

end Data

end TopologyByExample.MooreTraces
