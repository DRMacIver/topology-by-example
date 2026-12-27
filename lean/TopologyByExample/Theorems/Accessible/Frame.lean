/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Boxes
public import Mathlib.Algebra.Order.Round
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Pointed interval coordinates and their integer labels

We use closed links of radius two thirds. Every point has at least one
label. Two labels for the same point differ by at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Accessible

/-- A real coordinate vanishing at a chosen point, with a finite label bound. -/
structure Frame {X : Type*} [MetricSpace X] (p : X) where
  /-- The coordinate. -/
  q : X → ℝ
  /-- Continuity of the reading. -/
  cont : Continuous q
  /-- The marked point is at zero. -/
  zero : q p = 0
  /-- Maximum label magnitude. -/
  size : ℕ
  /-- Labels suffice for the whole chart. -/
  bound : ∀ x, |q x| ≤ size

namespace Frame

variable {X : Type*} [MetricSpace X] {p : X} (F : Frame p) {x : X} {i j : ℤ}

/-- The initial frame. -/
def start (p : X) : Frame p :=
  ⟨fun _ ↦ 0, continuous_const, rfl, 0, by simp⟩

/-- The closed link with integer label `i` contains `x`. -/
def Allows (x : X) (i : ℤ) : Prop :=
  i.natAbs ≤ F.size ∧ |F.q x - (i : ℝ)| ≤ 2 / 3

/-- Distinct points far apart in the space have separated chart readings. -/
def Fine (ε : ℝ) : Prop := ∀ x y, |F.q x - F.q y| ≤ 12 → dist x y < ε

theorem round_bound (x : X) : (round (F.q x)).natAbs ≤ F.size := by
  have h : |((round (F.q x) : ℤ) : ℝ)| < (F.size : ℝ) + 1 := by
    rw [← sub_zero (round (F.q x) : ℝ)]
    refine lt_of_le_of_lt (abs_sub_le _ (F.q x) _) ?_
    rw [abs_sub_comm, sub_zero]
    linarith [abs_sub_round (F.q x), F.bound x]
  have h' : ((round (F.q x)).natAbs : ℝ) < ↑(F.size + 1) := by
    simpa only [Nat.cast_natAbs, Int.cast_abs, Nat.cast_add, Nat.cast_one] using h
  exact Nat.le_of_lt_succ (Nat.cast_lt.mp h')

theorem exists_label (x : X) : ∃ i, F.Allows x i :=
  ⟨round (F.q x), F.round_bound x, by linarith [abs_sub_round (F.q x)]⟩

theorem allows_zero : F.Allows p 0 := by
  norm_num [Allows, F.zero]

theorem closed (i : ℤ) : IsClosed {x | F.Allows x i} :=
  (isClosed_const).inter (isClosed_le (F.cont.sub continuous_const).abs continuous_const)

theorem allows_near (hi : F.Allows x i) (hj : F.Allows x j) : (i - j).natAbs ≤ 1 := by
  have h : |(i : ℝ) - j| < 2 := by
    refine lt_of_le_of_lt (abs_sub_le _ (F.q x) _) ?_
    rw [abs_sub_comm (i : ℝ)]
    linarith [hi.2, hj.2]
  have h' : (i - j).natAbs < 2 := by
    have h'' : ((i - j).natAbs : ℝ) < (2 : ℝ) := by
      simpa only [Nat.cast_natAbs, Int.cast_abs, Int.cast_sub] using h
    exact_mod_cast h''
  omega

theorem allows_fine {ε : ℝ} (h : F.Fine ε) {y : X} (hi : F.Allows x i) (hj : F.Allows y j)
    (hd : (i - j).natAbs ≤ 8) : dist x y < ε := by
  have hh := (int_dist_iff (m := 8)).mpr hd
  norm_num at hh
  apply h
  exact (abs_sub_le _ (i : ℝ) _).trans (by
    linarith [hi.2, hj.2, abs_sub_le (F.q y) (j : ℝ) (i : ℝ),
      abs_sub_comm (i : ℝ) (F.q y), abs_sub_comm (i : ℝ) (j : ℝ)])

/-- Nearby points use only labels allowed at the given point. -/
theorem eventually_allows (x : X) :
    ∀ᶠ y in 𝓝 x, ∀ i : ℤ, F.Allows y i → F.Allows x i := by
  have hfin : {i : ℤ | i.natAbs ≤ F.size}.Finite := by
    apply (finite_Icc (-(F.size : ℤ)) (F.size : ℤ)).subset
    intro i hi
    change i.natAbs ≤ F.size at hi
    rw [mem_Icc]
    omega
  have hh : ∀ᶠ y in 𝓝 x, ∀ i ∈ {i : ℤ | i.natAbs ≤ F.size}, F.Allows y i → F.Allows x i := by
    refine (Filter.eventually_all_finite hfin).mpr fun i _ ↦ ?_
    by_cases h : F.Allows x i
    · exact Filter.Eventually.of_forall (fun _ _ ↦ h)
    exact ((F.closed i).isOpen_compl.eventually_mem h).mono fun _ hy hi ↦ (hy hi).elim
  exact hh.mono fun _ hy i hi ↦ hy i hi.1 hi

/-- Clamp to the range of a frame and sample one point for each real
coordinate. The readings move by at most the original change of coordinate. -/
theorem sample [CompactSpace X] [PreconnectedSpace X] :
    ∃ s : ℝ → X, (∀ x, F.q (s (F.q x)) = F.q x) ∧
      ∀ a b, |F.q (s a) - F.q (s b)| ≤ |a - b| := by
  obtain ⟨u, _, hu⟩ := isCompact_univ.exists_isMinOn ⟨p, mem_univ _⟩ F.cont.continuousOn
  obtain ⟨v, _, hv⟩ := isCompact_univ.exists_isMaxOn ⟨p, mem_univ _⟩ F.cont.continuousOn
  have h (a : ℝ) : ∃ z, F.q z = max (F.q u) (min (F.q v) a) :=
    intermediate_value_univ u v F.cont ⟨le_max_left _ _,
      max_le (hu (mem_univ v)) (min_le_left _ _)⟩
  choose s hs using h
  refine ⟨s, fun x ↦ ?_, fun a b ↦ ?_⟩
  · rw [hs, min_eq_right (hv (mem_univ x)), max_eq_right (hu (mem_univ x))]
  rw [hs, hs]
  refine (abs_max_sub_max_le_max _ _ _ _).trans (max_le (by simp) ?_)
  exact (abs_min_sub_min_le_max _ _ _ _).trans (max_le (by simp) le_rfl)

end Frame

end TopologyByExample.Accessible
