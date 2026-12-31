/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# A cyclic comparison on ternary sequences

At the first different digit, compare by the three-cycle on the alphabet. Comparisons of
different sequences persist under finite initial segment restrictions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SplitTernary

open TopologicalSpace

/-- Ternary Cantor space. -/
abbrev Branch := ℕ → Fin 3

/-- Agreement in the first n digits. -/
def Same (x y : Branch) (n : ℕ) : Prop := ∀ i < n, x i = y i

/-- The cyclic tournament on three digits. -/
def Beats (a b : Fin 3) : Prop :=
  (a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 2) ∨ (a = 2 ∧ b = 0)

/-- Compare by the first different digit. -/
def Ahead (x y : Branch) : Prop := ∃ n, Same x y n ∧ Beats (x n) (y n)

variable {x y z : Branch} {n m : ℕ}

/-- Initial agreement passes to shorter prefixes. -/
theorem Same.mono (h : Same x y n) (h' : m ≤ n) : Same x y m :=
  fun i hi => h i (hi.trans_le h')

/-- Initial agreement is symmetric. -/
theorem Same.symm (h : Same x y n) : Same y x n := fun i hi => (h i hi).symm

/-- Initial agreement is transitive. -/
theorem Same.trans (h : Same x y n) (g : Same y z n) : Same x z n :=
  fun i hi => (h i hi).trans (g i hi)

/-- Basic cylinders in ternary Cantor space. -/
theorem cylinder_open (x : Branch) (n : ℕ) : IsOpen {y | Same x y n} := by
  have e : {y | Same x y n} = ⋂ i ∈ Iio n, {y : Branch | x i = y i} := by
    ext y
    simp [Same]
  rw [e]
  refine (finite_Iio n).isOpen_biInter fun i _ => ?_
  have h := (isOpen_discrete ({x i} : Set (Fin 3))).preimage
    (show Continuous (fun y : Branch => y i) from continuous_apply _)
  change IsOpen {y : Branch | y i = x i} at h
  simpa only [eq_comm] using h

/-- Cyclic comparison is strict. -/
theorem Beats.ne {a b : Fin 3} (h : Beats a b) : a ≠ b := by
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> decide

/-- Cyclic comparison is asymmetric. -/
theorem Beats.asymm {a b : Fin 3} (h : Beats a b) : ¬ Beats b a := by
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> simp [Beats]

/-- Different digits are comparable. -/
theorem beats_or (a b : Fin 3) (h : a ≠ b) : Beats a b ∨ Beats b a := by
  unfold Beats
  omega

/-- Every two distinct branches are comparable. -/
theorem ahead_or (h : x ≠ y) : Ahead x y ∨ Ahead y x := by
  classical
  have hh := Function.ne_iff.mp h
  let n := Nat.find hh
  have hn : Same x y n := fun i hi => not_not.mp (Nat.find_min hh hi)
  exact (beats_or (x n) (y n) (Nat.find_spec hh)).imp
    (fun h' => ⟨n, hn, h'⟩) (fun h' => ⟨n, hn.symm, h'⟩)

/-- The comparison on branches is asymmetric. -/
theorem Ahead.asymm (h : Ahead x y) : ¬ Ahead y x := by
  obtain ⟨n, hn, h⟩ := h
  rintro ⟨m, hm, g⟩
  rcases lt_trichotomy n m with h' | rfl | h'
  · exact h.ne (hm _ h').symm
  · exact h.asymm g
  · exact g.ne (hn _ h').symm

/-- The comparison on branches is strict. -/
theorem Ahead.ne (h : Ahead x y) : x ≠ y := by
  rintro rfl
  exact h.asymm h

/-- Comparisons persist in pairs of basic cylinders. -/
theorem Ahead.stable (h : Ahead x y) :
    ∃ n, ∀ x' y', Same x x' n → Same y y' n → Ahead x' y' := by
  obtain ⟨m, he, hm⟩ := h
  refine ⟨m + 1, fun x' y' hx hy => ⟨m, ?_, ?_⟩⟩
  · exact ((hx.symm.mono m.le_succ).trans he).trans (hy.mono m.le_succ)
  · rw [← hx m m.lt_succ_self, ← hy m m.lt_succ_self]
    exact hm

end TopologyByExample.OpenProblems.Resolved.SplitTernary
