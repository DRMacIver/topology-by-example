/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.Theorems.SparseTwin012
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Data.ZMod.Basic
import Mathlib.Order.Interval.Finset.Nat

/-!
# Binary tests for the Comfort group preorder

A sequence of bits codes the successive changes of a colouring of the
natural numbers. Pointwise addition makes functionals on these codes
into a compact Boolean group. We use the subgroup of linear functionals
which, after thinning any infinite set of change points, vanish on the
codes whose colouring is zero almost everywhere for a prescribed
ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.ComfortGroups

open Set Filter Topology

/-- Colours with addition modulo two. -/
abbrev Bit := ZMod 2

/-- Codes for colourings. -/
abbrev Code := ℕ → Bit

/-- The ambient product group. -/
abbrev Point := Code → Bit

/-- A linear functional on the codes. -/
def Linear (x : Point) : Prop :=
  x 0 = 0 ∧ (∀ f g, x (f + g) = x f + x g) ∧ ∀ b : Bit, ∀ f, x (b • f) = b * x f

/-- All changes of the colouring take place in `D`. -/
def On (D : Set ℕ) (f : Code) : Prop := ∀ i, f i ≠ 0 → i ∈ D

/-- Read the colouring at position `n`. -/
def read (n : ℕ) (f : Code) : Bit := ∑ i ∈ Finset.range (n + 1), f i

/-- The vanishing condition on the subspace associated to `D`. -/
def Vanishes (p : BetaNatRemainder) (x : Point) (D : Set ℕ) : Prop :=
  ∀ f, On D f → (∀ᶠ n in (p.val : Filter ℕ), read n f = 0) → x f = 0

/-- Linear tests that admit witnesses inside any infinite set of change points. -/
def Good (p : BetaNatRemainder) (x : Point) : Prop :=
  Linear x ∧ ∀ C : Set ℕ, C.Infinite → ∃ D ⊆ C, D.Infinite ∧ Vanishes p x D

/-- The part of a code through position `n`. -/
def front (n : ℕ) (f : Code) : Code := fun i ↦ if i ≤ n then f i else 0

/-- The code with one change at position `n`. -/
def unit (n : ℕ) : Code := fun i ↦ if i = n then 1 else 0

theorem read_linear (n : ℕ) : Linear (read n) := by
  refine ⟨by simp [read], fun f g ↦ ?_, fun b f ↦ ?_⟩
  · simp only [read, Pi.add_apply, Finset.sum_add_distrib]
  · simp only [read, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]

theorem read_good (p : BetaNatRemainder) (n : ℕ) : Good p (read n) := by
  refine ⟨read_linear n, fun C hC ↦
    ⟨C \ Iic n, sdiff_subset, hC.sdiff (finite_Iic n), ?_⟩⟩
  intro f hf _
  exact Finset.sum_eq_zero fun i hi ↦ by
    by_contra h
    exact (hf i h).2 (Nat.le_of_lt_succ (Finset.mem_range.mp hi))

private theorem front_sum (n : ℕ) (f : Code) :
    front n f = ∑ i ∈ Finset.range (n + 1), f i • unit i := by
  ext j
  simp [front, Finset.sum_apply, unit]

private theorem map_sum {x : Point} (hx : Linear x) (s : Finset ℕ) (g : ℕ → Code) :
    x (∑ i ∈ s, g i) = ∑ i ∈ s, x (g i) := by
  induction s using Finset.induction_on with
  | empty => simpa using hx.1
  | @insert a s ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, hx.2.1, ih]

/-- Constant values on the contributing units determine the value on the front. -/
theorem map_front {x : Point} (hx : Linear x) {n : ℕ} {f : Code} {b : Bit}
    (h : ∀ i ≤ n, f i ≠ 0 → x (unit i) = b) : x (front n f) = read n f * b := by
  rw [front_sum, map_sum hx, read, Finset.sum_mul]
  refine Finset.sum_congr rfl fun i hi ↦ ?_
  rw [hx.2.2]
  by_cases he : f i = 0
  · rw [he, zero_mul, zero_mul]
  rw [h _ (Nat.le_of_lt_succ (Finset.mem_range.mp hi)) he]

theorem read_front {m n : ℕ} (hmn : n ≤ m) (f : Code) :
    read m (front n f) = read n f := by
  have ht (i : ℕ) (hi : i ≤ n) : read m (unit i) = 1 := by
    have h : i < m + 1 := Nat.lt_succ_of_le (hi.trans hmn)
    simp [read, unit, h]
  exact (map_front (read_linear m) (fun i hi _ ↦ ht i hi)).trans (mul_one _)

theorem vanishes_mono {p : BetaNatRemainder} {x : Point} {D E : Set ℕ}
    (h : Vanishes p x D) (he : E ⊆ D) : Vanishes p x E :=
  fun f hf ↦ h f (fun i hi ↦ he (hf i hi))

end TopologyByExample.OpenProblems.Resolved.ComfortGroups
