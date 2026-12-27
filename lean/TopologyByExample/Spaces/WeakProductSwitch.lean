/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductTests
public import Mathlib.Algebra.Group.Defs

/-!
# A group with a disjoint isolated point

Remember whether a coordinate is active and, if so, the group value
in that coordinate. Use the identity in place of any missing value.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

/-- The isolated point is the right summand. -/
abbrev Factor (G : Type) := G ⊕ Unit

variable {G I : Type}

/-- The isolated point. -/
def star : Factor G := Sum.inr ()

/-- The left summand is active. -/
def active : Factor G → Bool := Sum.elim (fun _ ↦ true) (fun _ ↦ false)

variable [One G]

/-- A missing entry is read as the identity. -/
def value : Factor G → G := Sum.elim id (fun _ ↦ 1)

/-- Fill an active slot or return the isolated point. -/
def slot (t : Bool) (v : G) : Factor G := if t then Sum.inl v else star

theorem recover (x : Factor G) : slot (active x) (value x) = x := by
  rcases x with a|⟨⟩ <;> rfl

omit [One G] in
@[simp] theorem active_slot (t : Bool) (v : G) : active (slot t v) = t := by
  cases t <;> rfl

theorem inactive {x : Factor G} (h : active x = false) : x = star := by
  rw [← recover x, h]
  rfl

open Classical in
/-- Binary characteristic function for the live coordinates at the centre. -/
def baseBit (L : Set I) (i : I) : Bool := decide (i ∈ L)

@[simp] theorem baseBit_true (L : Set I) (i : I) : baseBit L i = true ↔ i ∈ L := by
  simp [baseBit]

variable (G) in
/-- The centre has the group identity on L and the isolated point elsewhere. -/
def base (L : Set I) (i : I) : Factor G := slot (baseBit L i) 1

/-- Weak product of these pointed sums. -/
abbrev Mixed (G : Type) [One G] (L : Set I) := Space (base G L)

variable (L : Set I) (i : I)

@[simp] theorem active_base : active (base G L i) = baseBit L i := active_slot _ _

@[simp] theorem value_base : value (base G L i) = 1 := by
  unfold base
  cases baseBit L i <;> rfl

variable [TopologicalSpace G]

omit [One G] in
theorem active_continuous : Continuous (active (G := G)) :=
  continuous_const.sumElim continuous_const

theorem value_continuous : Continuous (value (G := G)) :=
  continuous_id.sumElim continuous_const

omit [One G] in
theorem slot_continuous (t : Bool) : Continuous (slot (G := G) t) := by
  cases t
  · exact continuous_const
  exact continuous_inl

end Switch

end TopologyByExample.WeakProduct
