/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Cylinders
public import TopologyByExample.Spaces.TodorcevicPairs.Matching
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Data.Finset.Sum

/-!
# A zero-dimensional space of finitely many sheets

Each sheet omits one of the finitely many colours in its clopen tests. Taking a point of
the same rank from each sheet gives a closed discrete set in the full product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.TodorcevicPairs.Threshold

local notation "Γ" => BoundingIndex

/-- One point of a sheet for every rank in the scale. -/
structure Space (n : ℕ) where
  /-- The colour excluded by tests on this sheet. -/
  sheet : Fin (n + 1)
  /-- A rank in the bounding scale. -/
  rank : Γ

variable {n : ℕ}

/-- Reduction of the colouring to the sheet labels. -/
def label (n k : ℕ) : Fin (n + 1) := ⟨k % (n + 1), Nat.mod_lt _ (Nat.succ_pos _)⟩

theorem label_val (d : Fin (n + 1)) : label n d.val = d := Fin.ext (Nat.mod_eq_of_lt d.isLt)

/-- A point passes the test at its own rank, or when its pair with the testing rank avoids
the sheet colour. -/
def test (p : Space n) (z : Γ) : ℕ :=
  if p.rank = z ∨ label n (Scale.color p.rank z) ≠ p.sheet then 1 else 0

theorem test_eq_one (p : Space n) (z : Γ) :
    test p z = 1 ↔ p.rank = z ∨ label n (Scale.color p.rank z) ≠ p.sheet := by
  unfold test
  split
  · exact iff_of_true rfl ‹_›
  · exact iff_of_false (by decide) ‹_›

/-- A spare colour allows equality to be treated as an ordinary pair comparison. -/
theorem test_of_spare (p : Space n) (z : Γ) {d : Fin (n + 1)} (hd : p.sheet ≠ d) :
    test p z = if label n (Scale.shade d.val p.rank z) ≠ p.sheet then 1 else 0 := by
  by_cases h : p.rank = z
  · rw [test, ite_eq_left (Or.inl h), Scale.shade, ite_eq_left h, label_val,
      ite_eq_left (Ne.symm hd)]
  · simp only [test, Scale.shade, h, false_or, ite_false]

/-- The sheet, the entries of the corresponding scale function, and all clopen tests. -/
def read (p : Space n) : ℕ ⊕ Γ → ℕ
  | .inl 0 => p.sheet.val
  | .inl (k + 1) => Scale.f p.rank k
  | .inr z => test p z

instance : TopologicalSpace (Space n) := induced read inferInstance

theorem inducing : IsInducing (read (n := n)) := ⟨rfl⟩

theorem read_injective : Function.Injective (read (n := n)) := by
  rintro ⟨i, a⟩ ⟨j, b⟩ h
  have he : i = j := Fin.ext (congrFun h (.inl 0))
  have hr : a = b := Scale.injective (funext fun k ↦ congrFun h (.inl (k + 1)))
  rw [he, hr]

instance : T2Space (Space n) := .of_injective_continuous read_injective inducing.continuous

instance : ZeroDimensionalSpace (Space n) := zeroDimensional_of_cube inducing

/-- The space has cardinality exactly the bounding number. -/
theorem cardinality (n : ℕ) : #(Space n) = boundingNumber := by
  let e : Space n ≃ Fin (n + 1) × Γ :=
    ⟨fun p ↦ (p.sheet, p.rank), fun q ↦ ⟨q.1, q.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_prod, cardinal_boundingIndex, lift_uzero, lift_uzero]
  exact Cardinal.mul_eq_right aleph0_lt_boundingNumber.le
    (mk_le_aleph0.trans aleph0_lt_boundingNumber.le) (mk_ne_zero_iff.mpr inferInstance)

/-- One point on every sheet of rank a. -/
def row (n : ℕ) (a : Γ) (i : Fin (n + 1)) : Space n := ⟨i, a⟩

/-- The diagonal in the product having one factor per colour. -/
def diagonal (n : ℕ) : Set (Fin (n + 1) → Space n) := range (row n)

theorem cardinality_diagonal (n : ℕ) : #(diagonal n) = boundingNumber := by
  refine (mk_range_eq (row n) ?_).trans cardinal_boundingIndex
  exact fun _ _ h ↦ congrArg Space.rank (congrFun h 0)

private theorem continuous_read (i : Fin (n + 1)) (j : ℕ ⊕ Γ) :
    Continuous (fun x : Fin (n + 1) → Space n ↦ read (x i) j) :=
  (continuous_apply j).comp (inducing.continuous.comp (continuous_apply i))

theorem isClosed_diagonal (n : ℕ) : IsClosed (diagonal n) := by
  let A (i : Fin (n + 1)) := {x : Fin (n + 1) → Space n | read (x i) (.inl 0) = i.val}
  let B (i : Fin (n + 1)) (k : ℕ) := {x : Fin (n + 1) → Space n |
    read (x i) (.inl (k + 1)) = read (x 0) (.inl (k + 1))}
  have he : diagonal n = (⋂ i, A i) ∩ ⋂ i, ⋂ k, B i k := by
    ext x
    constructor
    · rintro ⟨a, rfl⟩
      exact ⟨mem_iInter.mpr fun _ ↦ rfl, mem_iInter₂.mpr fun _ _ ↦ rfl⟩
    · rintro ⟨ha, hb⟩
      refine ⟨(x 0).rank, funext fun i ↦ ?_⟩
      have hs : (x i).sheet = i := Fin.ext (mem_iInter.mp ha i)
      have hr : (x i).rank = (x 0).rank :=
        Scale.injective (funext fun k ↦ mem_iInter₂.mp hb i k)
      exact congrArg₂ Space.mk hs.symm hr.symm
  rw [he]
  refine IsClosed.inter (isClosed_iInter fun i ↦ ?_) (isClosed_iInter fun i ↦
    isClosed_iInter fun k ↦ ?_)
  · exact isClosed_eq (continuous_read i (.inl 0)) continuous_const
  · exact isClosed_eq (continuous_read i (.inl (k + 1))) (continuous_read 0 (.inl (k + 1)))

theorem isDiscrete_diagonal (n : ℕ) : IsDiscrete (diagonal n) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨a, rfl⟩
  let U (i : Fin (n + 1)) := {x : Fin (n + 1) → Space n | test (x i) a = 1}
  have ho (i : Fin (n + 1)) : IsOpen (U i) :=
    (isOpen_discrete {1}).preimage (continuous_read i (.inr a))
  refine ⟨_, isOpen_iInter_of_finite ho, ?_⟩
  ext x
  constructor
  · rintro ⟨h, b, rfl⟩
    let i := label n (Scale.color b a)
    have h₁ : test (row n b i) a = 1 := mem_iInter.mp h i
    have he : b = a := (test_eq_one _ _).mp h₁ |>.resolve_right (fun hn ↦ hn rfl)
    exact congrArg (row n) he
  · rintro rfl
    exact ⟨mem_iInter.mpr fun i ↦ (test_eq_one _ _).mpr (.inl rfl), a, rfl⟩

end TopologyByExample.TodorcevicPairs.Threshold
