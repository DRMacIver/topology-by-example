/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Orthogonal
public import Mathlib.Algebra.Order.Archimedean.Basic
public import Mathlib.Data.Rat.Cast.CharZero
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
# Choosing a common lattice spacing

The levels of all walls under consideration may be put on one
arbitrarily fine uniform lattice, by successive subdivision.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Set

variable {h a b c ε : ℝ}

/-- A level of a lattice of spacing h. -/
def Line (h a : ℝ) : Prop := ∃ k : ℤ, a = k * h

theorem Level.zero : Level 0 := ⟨0, Rat.cast_zero⟩

theorem Level.neg (ha : Level a) : Level (-a) := by
  obtain ⟨q, rfl⟩ := ha
  exact ⟨-q, Rat.cast_neg _⟩

theorem Level.add (ha : Level a) (hb : Level b) : Level (a + b) := by
  obtain ⟨q, rfl⟩ := ha
  obtain ⟨p, rfl⟩ := hb
  exact ⟨q + p, Rat.cast_add ..⟩

theorem Level.div (ha : Level a) (hb : Level b) : Level (a / b) := by
  obtain ⟨q, rfl⟩ := ha
  obtain ⟨p, rfl⟩ := hb
  exact ⟨q / p, Rat.cast_div ..⟩

theorem Level.nat (n : ℕ) : Level n := ⟨n, Rat.cast_natCast _⟩

theorem Line.subdivide (ha : Line h a) (n : ℕ) (hn : 0 < n) : Line (h / n) a := by
  obtain ⟨k, rfl⟩ := ha
  refine ⟨k * n, ?_⟩
  rw [Int.cast_mul, Int.cast_natCast]
  have hp : 0 < (n : ℝ) := by exact_mod_cast hn
  field_simp

theorem Level.subdivide (ha : Level a) (hl : Level h) (hp : 0 < h) :
    ∃ n : ℕ, 0 < n ∧ Line (h / n) a := by
  obtain ⟨q, he⟩ := ha.div hl
  rw [Rat.cast_def, eq_div_iff hp.ne'] at he
  refine ⟨q.den, q.den_pos, q.num, he.symm.trans ?_⟩
  rw [div_mul_eq_mul_div, ← mul_div_assoc]

theorem Level.small (hε : 0 < ε) : ∃ h, Level h ∧ 0 < h ∧ h < ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨_, ?_, by positivity, hn⟩
  exact (show Level 1 from ⟨1, Rat.cast_one⟩).div
    ((Level.nat _).add ⟨1, Rat.cast_one⟩)

theorem spacing {s : Set ℝ} (hs : s.Finite) (hl : ∀ a ∈ s, Level a) (hε : 0 < ε) :
    ∃ h, Level h ∧ 0 < h ∧ h < ε ∧ ∀ a ∈ s, Line h a := by
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    obtain ⟨h, hh, hp, he⟩ := Level.small hε
    exact ⟨h, hh, hp, he, by simp⟩
  | @insert a s _ _ ih =>
    obtain ⟨h, hh, hp, he, hm⟩ := ih (fun _ hx ↦ hl _ (mem_insert_of_mem _ hx))
    obtain ⟨n, hn, ht⟩ := (hl a (mem_insert ..)).subdivide hh hp
    have h₁ : (1 : ℝ) ≤ n := by exact_mod_cast hn
    refine ⟨_, hh.div (Level.nat n), by positivity, lt_of_le_of_lt
      (div_le_self hp.le h₁) he, ?_⟩
    intro x hx
    rcases mem_insert_iff.mp hx with rfl | hs
    · exact ht
    exact (hm _ hs).subdivide n hn

end TopologyByExample.FixedPointIndex.Cubical
