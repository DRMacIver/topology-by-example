/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Carriers

/-!
# Recognizing suborders by tables of images

A table of nine-bit labels gives an isomorphism to the suborder
specified by a mask once its range is that mask and it preserves and
reflects comparisons. Antisymmetry gives injectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores

open MapSearch

namespace Table

/-- Range of the indicated initial segment of a table of nine-bit values. -/
def covered (t : ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => Nat.lor (covered t n) (Nat.shiftLeft 1 (blk 9 t n))

theorem covered_spec (t n x : ℕ) :
    (covered t n).testBit x = true ↔ ∃ j < n, blk 9 t j = x := by
  induction n with
  | zero => simp [covered]
  | succ n ih =>
    change (covered t n ||| 1 <<< blk 9 t n).testBit x = true ↔ _
    rw [Nat.testBit_lor, Bool.or_eq_true, ih, Nat.one_shiftLeft, Nat.testBit_two_pow,
      decide_eq_true_eq]
    constructor
    · rintro (⟨j, hj, e⟩ | e)
      · exact ⟨j, Nat.lt_succ_of_lt hj, e⟩
      exact ⟨n, Nat.lt_succ_self n, e⟩
    rintro ⟨j, hj, e⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with h | rfl
    · exact Or.inl ⟨j, h, e⟩
    exact Or.inr e

/-- The table has exactly the required range and compares every pair correctly. -/
def check (c : Code) (s t : ℕ) : Bool :=
  Nat.beq (covered t c.n) s &&
    natAll (fun y ↦ Nat.blt (blk 9 t y) ambient.n &&
      natAll (fun x ↦ MapSearch.bit (c.row y) x ==
        MapSearch.bit (ambient.row (blk 9 t y)) (blk 9 t x)) c.n) c.n

variable {c : Code} {s t : ℕ} (h : check c s t = true)

include h in
theorem covered_eq : covered t c.n = s := by
  rw [check, Bool.and_eq_true] at h
  exact Nat.eq_of_beq_eq_true h.1

include h in
theorem lt (y : c.Space) : blk 9 t y.val < ambient.n := by
  rw [check, Bool.and_eq_true] at h
  have v := natAll_sound h.2 y.val y.lt
  rw [Bool.and_eq_true, Nat.blt_eq] at v
  exact v.1

/-- Read a checked table as a map onto the indicated suborder. -/
def toFun (h : check c s t = true) (x : c.Space) : carrier s :=
  ⟨⟨blk 9 t x.val, lt h x⟩, by
    change s.testBit (blk 9 t x.val) = true
    rw [← covered_eq h, covered_spec]
    exact ⟨x.val, x.lt, rfl⟩⟩

theorem le_iff (x y : c.Space) : toFun h x ≤ toFun h y ↔ x ≤ y := by
  have hh := h
  rw [check, Bool.and_eq_true] at hh
  have v := natAll_sound hh.2 y.val y.lt
  rw [Bool.and_eq_true] at v
  have z := natAll_sound v.2 x.val x.lt
  rw [MapSearch.bit_eq, MapSearch.bit_eq, beq_iff_eq] at z
  change (toFun h x).val ≤ (toFun h y).val ↔ x ≤ y
  rw [Code.le_iff_testBit, Code.le_iff_testBit, z]
  rfl

theorem bijective : Function.Bijective (toFun h) := by
  constructor
  · exact fun x y e ↦ le_antisymm ((le_iff h x y).mp e.le) ((le_iff h y x).mp e.ge)
  rintro ⟨y, hy⟩
  have hmem : s.testBit y.val = true := hy
  rw [← covered_eq h, covered_spec] at hmem
  obtain ⟨j, hj, e⟩ := hmem
  exact ⟨⟨j, hj⟩, Subtype.ext (Code.Space.ext e)⟩

/-- A checked table induces an order isomorphism. -/
noncomputable def iso (h : check c s t = true) : c.Space ≃o ↥(carrier s) where
  toEquiv := Equiv.ofBijective (toFun h) (bijective h)
  map_rel_iff' := le_iff h _ _

end Table

end TopologyByExample.FinitePoset.HigmanCores
