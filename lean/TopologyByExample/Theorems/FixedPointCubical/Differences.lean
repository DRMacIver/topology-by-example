/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Lattice
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases

/-!
# Difference operators with two-element coefficients

Index both vertices and cubes by lower corners. Steps are extended
arbitrarily to permutations outside the working region, so that
summation by parts uses literal inverse steps. Commutation of steps
is only needed where a whole unit cube is present.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

variable {α : Type*}

/-- Three coordinate steps on a finite array of lattice positions. -/
abbrev Steps (α : Type*) := Axis → Equiv.Perm α

/-- A scalar value for each position and direction. -/
abbrev VectorBits (α : Type*) := Axis → α → Bit

/-- Either an edge set or a face set, according to convention. -/
abbrev Marks (α : Type*) := Axis → α → Prop

/-- The direction after a given direction in cyclic order. -/
def nextAxis (i : Axis) : Axis := i + 1

/-- The direction before a given direction in cyclic order. -/
def prevAxis (i : Axis) : Axis := i + 2

@[simp]
theorem next_next (i : Axis) : nextAxis (nextAxis i) = prevAxis i := by
  fin_cases i <;> rfl

@[simp]
theorem prev_prev (i : Axis) : prevAxis (prevAxis i) = nextAxis i := by
  fin_cases i <;> rfl

@[simp]
theorem next_prev (i : Axis) : nextAxis (prevAxis i) = i := by
  fin_cases i <;> rfl

@[simp]
theorem prev_next (i : Axis) : prevAxis (nextAxis i) = i := by
  fin_cases i <;> rfl

namespace Steps

variable (s : Steps α)

/-- Difference of a function on vertices along one edge. -/
def diff (i : Axis) (p : α → Bit) (x : α) : Bit := p x + p (s i x)

/-- The gradient of a potential. -/
def grad (p : α → Bit) : VectorBits α := fun i ↦ diff s i p

/-- The sum around each square. -/
def curl (f : VectorBits α) : VectorBits α :=
  fun i x ↦ diff s (nextAxis i) (f (prevAxis i)) x +
    diff s (prevAxis i) (f (nextAxis i)) x

/-- The sum over the six faces of a cube. -/
def divergence (F : VectorBits α) (x : α) : Bit := ∑ i, diff s i (F i) x

/-- Exactness, restricted to specified edges and squares. -/
def Complete (e q : Marks α) : Prop :=
  ∀ f : VectorBits α, (∀ i x, q i x → curl s f i x = 0) →
    ∃ p : α → Bit, ∀ i x, e i x → f i x = grad s p i x

theorem diff_add (i : Axis) (p q : α → Bit) (x : α) :
    diff s i (p + q) x = diff s i p x + diff s i q x := by
  simp only [diff, Pi.add_apply]
  ac_rfl

theorem curl_add (f g : VectorBits α) :
    curl s (f + g) = curl s f + curl s g := by
  ext i x
  simp only [curl, Pi.add_apply, diff_add]
  ac_rfl

theorem diff_comm {x : α} {i j : Axis} (h : s i (s j x) = s j (s i x))
    (p : α → Bit) : diff s j (diff s i p) x = diff s i (diff s j p) x := by
  simp only [diff, h]
  ac_rfl

theorem div_curl {x : α} (h : ∀ i j, s i (s j x) = s j (s i x))
    (f : VectorBits α) : divergence s (curl s f) x = 0 := by
  have e (i : Axis) :
      diff s i (curl s f i) x =
        diff s i (diff s (nextAxis i) (f (prevAxis i))) x +
        diff s (prevAxis i) (diff s i (f (nextAxis i))) x := by
    unfold curl
    rw [diff_comm s (h i (prevAxis i))]
    exact diff_add s i (diff s (nextAxis i) (f (prevAxis i)))
      (diff s (prevAxis i) (f (nextAxis i))) x
  simp only [divergence, e, Fin.sum_univ_three]
  let a := diff s 0 (diff s 1 (f 2)) x
  let b := diff s 1 (diff s 2 (f 0)) x
  let c := diff s 2 (diff s 0 (f 1)) x
  change a + c + (b + a) + (c + b) = 0
  calc
    _ = (a + a) + (b + b) + (c + c) := by ac_rfl
    _ = _ := by simp only [bit_double, add_zero]

end Steps

end TopologyByExample.FixedPointIndex.Cubical
