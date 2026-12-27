/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Tactic.TypeStar

/-!
# Predecessors of a nonperiodic point along an orbit

A forward orbit passes through a nonperiodic point at most once.
Consequently each such point with more than one preimage has a
preimage missed by any prescribed orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

variable {X : Type*} {f : X → X} {a y : X}

/-- An earlier and a later visit to a point exhibit it as periodic. -/
theorem periodic_of_two_visits {m n : ℕ} (hmn : m < n)
    (hm : f^[m] a = y) (hn : f^[n] a = y) : y ∈ periodicPts f :=
  mk_mem_periodicPts (Nat.sub_pos_of_lt hmn) (show f^[n - m] y = y by
    rw [← hm, ← iterate_add_apply, Nat.sub_add_cancel hmn.le, hn, hm])

/-- A nonperiodic point has a unique time of arrival if it is ever visited. -/
theorem eq_of_iterate_eq_nonperiodic (hy : y ∉ periodicPts f)
    {m n : ℕ} (hm : f^[m] a = y) (hn : f^[n] a = y) : m = n :=
  le_antisymm (not_lt.mp fun h ↦ hy (periodic_of_two_visits h hn hm))
    (not_lt.mp fun h ↦ hy (periodic_of_two_visits h hm hn))

/-- A nonperiodic point with two distinct predecessors always has
a predecessor outside a given forward orbit. -/
theorem exists_preimage_notMem_orbit (a : X) (hy : y ∉ periodicPts f)
    (h : (f ⁻¹' {y}).Nontrivial) :
    ∃ x, f x = y ∧ x ∉ range (fun n : ℕ ↦ f^[n] a) := by
  obtain ⟨u, hu, v, hv, hne⟩ := h
  by_contra! hn
  obtain ⟨m, rfl⟩ := hn u hu
  obtain ⟨n, rfl⟩ := hn v hv
  have he := eq_of_iterate_eq_nonperiodic hy
    (show f^[m + 1] a = y by rw [iterate_succ_apply']; exact hu)
    (show f^[n + 1] a = y by rw [iterate_succ_apply']; exact hv)
  exact hne (congrArg (fun j ↦ f^[j] a) (Nat.succ.inj he))

end TopologyByExample
