/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Logic.Relation
public import Mathlib.Algebra.CharP.Basic

/-!
# Two-valued cocycles on nerves

Use a reflexive symmetric adjacency relation, filling all triangles.
A cocycle is an additive labelling on those triangles. Its exactness
is the existence of a potential on the vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

/-- Coefficients for the double covers. -/
abbrev Bit := ZMod 2

@[simp]
theorem bit_double (a : Bit) : a + a = 0 := by
  rw [← two_mul, show (2 : Bit) = 0 from rfl, zero_mul]

theorem bit_sum (a b : Bit) : a + (b + a) = b := by
  rw [add_left_comm, bit_double, add_zero]

/-- The nerve of a family for which we take all triangles to be filled. -/
structure Nerve (ι : Type*) where
  /-- Adjacency, including equality. -/
  edge : ι → ι → Prop
  refl (i) : edge i i
  symm {i j} : edge i j → edge j i

namespace Nerve

variable {ι : Type*} {A B : Nerve ι}

instance : LE (Nerve ι) :=
  ⟨fun A B ↦ ∀ ⦃i j⦄, A.edge i j → B.edge i j⟩

@[ext] theorem ext (h : ∀ i j, A.edge i j ↔ B.edge i j) : A = B := by
  cases A
  cases B
  congr
  exact funext fun i ↦ funext fun j ↦ propext (h i j)

instance : PartialOrder (Nerve ι) where
  le_refl _ _ _ h := h
  le_trans _ _ _ h k _ _ he := k (h he)
  le_antisymm _ _ h k := ext fun _ _ ↦ ⟨fun e ↦ h e, fun e ↦ k e⟩

/-- Every two vertices can be joined by a finite path. -/
def Joined (A : Nerve ι) : Prop :=
  ∀ i j, Relation.ReflTransGen A.edge i j

theorem Joined.mono (hA : A.Joined) (h : A ≤ B) : B.Joined := by
  intro i j
  induction hA i j with
  | refl => exact .refl
  | tail _ he ih => exact ih.tail (h he)

theorem Joined.eq {α : Type*} (hA : A.Joined) {p : ι → α}
    (he : ∀ ⦃i j⦄, A.edge i j → p i = p j) (i j : ι) : p i = p j := by
  induction hA i j with
  | refl => rfl
  | tail _ h ih => exact ih.trans (he h)

/-- A two-valued cochain whose sum vanishes on each triangle. -/
def Cycle (A : Nerve ι) (c : ι → ι → Bit) : Prop :=
  ∀ ⦃i j k⦄, A.edge i j → A.edge j k → A.edge i k → c i j + c j k = c i k

/-- A cochain obtained by adding the values of a potential at the two endpoints. -/
def Exact (A : Nerve ι) (c : ι → ι → Bit) : Prop :=
  ∃ p : ι → Bit, ∀ ⦃i j⦄, A.edge i j → c i j = p i + p j

/-- Vanishing of first cohomology with two-element coefficients. -/
def Splits (A : Nerve ι) : Prop :=
  ∀ c, A.Cycle c → A.Exact c

variable {c : ι → ι → Bit}

theorem Cycle.mono (hc : B.Cycle c) (h : A ≤ B) : A.Cycle c :=
  fun _ _ _ e f g ↦ hc (h e) (h f) (h g)

theorem Cycle.diag (h : A.Cycle c) (i : ι) : c i i = 0 := by
  have h' := h (A.refl i) (A.refl i) (A.refl i)
  exact h'.symm.trans (bit_double _)

theorem Cycle.symm (h : A.Cycle c) {i j : ι} (he : A.edge i j) : c i j = c j i := by
  apply add_right_cancel (b := c j i)
  rw [h he (A.symm he) (A.refl i), h.diag, bit_double]

theorem Exact.cycle (h : A.Exact c) : A.Cycle c := by
  obtain ⟨p, hp⟩ := h
  intro i j k hij hjk hik
  rw [hp hij, hp hjk, hp hik, add_assoc, ← add_assoc (p j), bit_double, zero_add]

end Nerve

end TopologyByExample.FixedPointIndex.Cubical
