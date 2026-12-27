/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveRows

/-!
# Coding finite systems by coordinate tuples

A finite schema gives three coordinate indices for each equation,
labelled either by an old law or by one prospective new law. For
a countable system there are only countably many such schemata.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open scoped ContDiff

/-- A finite tuple of real numbers. -/
abbrev Vec (n : ℕ) := Fin n → ℝ

/-- A finite list of equations on a common tuple of real coordinates. -/
structure Schema (A : Set Law) (n k : ℕ) where
  /-- Old law, or the proposed law at an empty label. -/
  label : Fin k → Option A
  /-- First coordinate index. -/
  i : Fin k → Fin n
  /-- Second coordinate index. -/
  j : Fin k → Fin n
  /-- Third coordinate index. -/
  l : Fin k → Fin n

namespace Schema

variable {A : Set Law} {n k : ℕ}

instance [Countable A] : Countable (Schema A n k) := by
  let code := fun p : Schema A n k ↦ (p.label, p.i, p.j, p.l)
  have h : Injective code := by
    rintro ⟨_, _, _, _⟩ ⟨_, _, _, _⟩ he
    simpa [code] using he
  exact h.countable

noncomputable section

variable (p : Schema A n k)

/-- Interpret the scheme after specifying the extra law. -/
def law (m : Law) (r : Fin k) : Law := (p.label r).elim m Subtype.val

/-- The tuple solves every old horizontal equation. -/
def old : Set (Vec n) :=
  {z | ∀ r (a : A), p.label r = some a → a.val.test (z (p.i r)) (z (p.j r)) (z (p.l r)) = 0}

/-- The tuple solves all the horizontal equations. -/
def solves (m : Law) (z : Vec n) : Prop :=
  ∀ r, (p.law m r).test (z (p.i r)) (z (p.j r)) (z (p.l r)) = 0

theorem solves_old {m : Law} {z : Vec n} (h : p.solves m z) : z ∈ p.old := by
  intro r a ha
  simpa [law, ha] using h r

/-- Residual for a list of heights. -/
def residual (m : Law) (z v : Vec n) (r : Fin k) : ℝ :=
  (p.law m r).residual (z (p.i r)) (v (p.i r)) (v (p.j r)) (v (p.l r))

/-- A combination of the residuals identically equal to one. -/
def obstruction (m : Law) (z : Vec n) (a : Vec k) : Prop :=
  p.solves m z ∧ ∀ v : Vec n, ∑ r, a r * p.residual m z v r = 1

theorem contradiction {m : Law} {z : Vec n} {a : Vec k} (h : p.obstruction m z a)
    (v : Vec n) (hv : ∀ r, p.residual m z v r = 0) : False := by
  have he := h.2 v
  simp only [hv, mul_zero, Finset.sum_const_zero, zero_ne_one] at he

end

end Schema

end TopologyByExample.JonesAdditive
