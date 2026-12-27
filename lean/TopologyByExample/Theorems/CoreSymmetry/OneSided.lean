/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.DFinsupp.Encodable
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Tactic.Abel

/-!
# A countable torsion group with discontinuous inversion

For the direct sum of the groups ℤ/(i+2), a basic neighbourhood
of zero requires m times each least nonnegative representative to
be at most i. Addition is continuous, while the coordinate generators
converge to zero and their inverses do not.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CoreSymmetry

namespace OneSided

/-- The direct sum of the cyclic groups of orders i+2. -/
abbrev Cycles := Π₀ i : ℕ, ZMod (i + 2)

/-- One-sided neighbourhoods of zero. -/
def U (m : ℕ) : Set Cycles := {x | ∀ i, m * (x i).val ≤ i}

theorem zero_mem (m : ℕ) : (0 : Cycles) ∈ U m := fun i ↦ by simp

theorem anti {m k : ℕ} (h : m ≤ k) : U k ⊆ U m :=
  fun _ hx i ↦ (Nat.mul_le_mul_right _ h).trans (hx i)

theorem zero_coord {m : ℕ} {x : Cycles} (h : x ∈ U m) {i : ℕ} (hi : i < m) : x i = 0 := by
  apply (ZMod.val_eq_zero _).mp
  by_contra hn
  exact hi.not_ge ((Nat.le_mul_of_pos_right m (Nat.pos_of_ne_zero hn)).trans (h i))

theorem add_mem {m : ℕ} {x y : Cycles} (hx : x ∈ U (2 * m)) (hy : y ∈ U (2 * m)) :
    x + y ∈ U m := by
  intro i
  rw [DFinsupp.add_apply]
  refine (Nat.mul_le_mul_left m (ZMod.val_add_le _ _)).trans ?_
  have ha := hx i
  have hb := hy i
  rw [Nat.mul_assoc] at ha hb
  rw [Nat.mul_add]
  omega

theorem interior {m : ℕ} {x : Cycles} (hx : x ∈ U m) :
    ∃ k, ∀ y ∈ U k, x + y ∈ U m := by
  obtain ⟨n, hn⟩ := x.support.finite_toSet.bddAbove
  refine ⟨max m (n + 1), fun y hy i ↦ ?_⟩
  rw [DFinsupp.add_apply]
  by_cases hi : x i = 0
  · rw [hi, zero_add]
    exact anti (le_max_left m _) hy i
  have hle : i ≤ n := hn (DFinsupp.mem_support_iff.mpr hi)
  rw [zero_coord hy (show i < max m (n + 1) by omega), add_zero]
  exact hx i

/-- The translation-invariant topology determined by the one-sided neighbourhoods. -/
@[instance_reducible] def topology : TopologicalSpace Cycles where
  IsOpen V := ∀ x ∈ V, ∃ m, ∀ y ∈ U m, x + y ∈ V
  isOpen_univ := fun _ _ ↦ ⟨0, fun _ _ ↦ trivial⟩
  isOpen_inter _ _ h k x hx := by
    obtain ⟨m, hm⟩ := h x hx.1
    obtain ⟨n, hn⟩ := k x hx.2
    exact ⟨max m n, fun y hy ↦
      ⟨hm y (anti (le_max_left _ _) hy), hn y (anti (le_max_right _ _) hy)⟩⟩
  isOpen_sUnion S h x hx := by
    obtain ⟨V, hv, hx⟩ := hx
    obtain ⟨m, hm⟩ := h V hv x hx
    exact ⟨m, fun y hy ↦ ⟨V, hv, hm y hy⟩⟩

attribute [local instance] topology

/-- The basic open sets at an arbitrary centre. -/
def ball (x : Cycles) (m : ℕ) := {z | z - x ∈ U m}

theorem ball_open (x : Cycles) (m : ℕ) : IsOpen (ball x m) := by
  intro z hz
  obtain ⟨k, hk⟩ := interior (show z - x ∈ U m from hz)
  refine ⟨k, fun y hy ↦ ?_⟩
  change z + y - x ∈ U m
  rw [add_sub_right_comm]
  exact hk y hy

theorem ball_self (x : Cycles) (m : ℕ) : x ∈ ball x m := by
  simp only [ball, mem_ofPred_eq, sub_self]
  exact zero_mem _

theorem basis {x : Cycles} {V : Set Cycles} (hv : IsOpen V) (hx : x ∈ V) :
    ∃ m, ball x m ⊆ V := by
  obtain ⟨m, hm⟩ := hv x hx
  exact ⟨m, fun y hy ↦ by simpa using hm (y - x) hy⟩

theorem second_countable : SecondCountableTopology Cycles := by
  have hb : IsTopologicalBasis (range (uncurry ball)) := by
    apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨⟨x, m⟩, rfl⟩
      exact ball_open _ _
    · intro x V hx hv
      obtain ⟨m, hm⟩ := basis hv hx
      exact ⟨_, mem_range_self (x, m), ball_self _ _, hm⟩
  exact hb.secondCountableTopology (countable_range _)

theorem hausdorff : T2Space Cycles := by
  constructor
  intro x y hxy
  obtain ⟨i, hi⟩ : ∃ i, x i ≠ y i := by
    by_contra! hn
    exact hxy (DFinsupp.ext hn)
  refine ⟨_, _, ball_open x (i + 1), ball_open y (i + 1), ball_self _ _, ball_self _ _,
    disjoint_left.mpr ?_⟩
  intro z hz hw
  have ha := zero_coord (show z - x ∈ U (i + 1) from hz) (Nat.lt_succ_self i)
  have hb := zero_coord (show z - y ∈ U (i + 1) from hw) (Nat.lt_succ_self i)
  rw [DFinsupp.sub_apply, sub_eq_zero] at ha hb
  exact hi (ha.symm.trans hb)

theorem continuous_addition : ContinuousAdd Cycles := by
  refine ⟨continuous_def.mpr fun V hv ↦ isOpen_prod_iff.mpr ?_⟩
  intro x y hxy
  obtain ⟨m, hm⟩ := hv (x + y) hxy
  refine ⟨_, _, ball_open x (2 * m), ball_open y (2 * m), ball_self _ _, ball_self _ _, ?_⟩
  rintro ⟨z, t⟩ ⟨hz, ht⟩
  have h := hm _ (add_mem (show z - x ∈ U (2 * m) from hz) (show t - y ∈ U (2 * m) from ht))
  change z + t ∈ V
  rwa [show x + y + (z - x + (t - y)) = z + t by abel] at h

theorem generator (m : ℕ) :
    ∃ x ∈ U m, -x ∉ U 1 := by
  let x : Cycles := DFinsupp.single m 1
  refine ⟨x, fun i ↦ ?_, ?_⟩
  · by_cases h : i = m
    · subst i
      simp [x, ZMod.val_one'' (show m + 2 ≠ 1 by omega)]
    · simp [x, DFinsupp.single_eq_of_ne h]
  · intro h
    have := h m
    rw [DFinsupp.neg_apply, show x m = 1 from DFinsupp.single_eq_same, one_mul,
      ZMod.val_neg_one] at this
    omega

theorem discontinuous : ¬Continuous (Neg.neg : Cycles → Cycles) := by
  intro h
  have ho : IsOpen (U 1) := fun _ h ↦ interior h
  obtain ⟨m, hm⟩ := ho.preimage h 0 (by simpa using zero_mem 1)
  obtain ⟨x, hx, hn⟩ := generator m
  exact hn (by simpa using hm x hx)

theorem torsion (x : Cycles) : ∃ n : ℕ, 0 < n ∧ n • x = 0 := by
  refine ⟨∏ i ∈ x.support, (i + 2), Nat.pos_of_ne_zero (Finset.prod_ne_zero_iff.mpr
    fun i _ ↦ by omega), ?_⟩
  ext i
  rw [DFinsupp.nsmul_apply, DFinsupp.zero_apply]
  by_cases h : x i = 0
  · simp [h]
  obtain ⟨k, hk⟩ := Finset.dvd_prod_of_mem (fun i : ℕ ↦ i + 2)
    (show i ∈ x.support from DFinsupp.mem_support_iff.mpr h)
  rw [hk, nsmul_eq_mul, Nat.cast_mul, ZMod.natCast_self, zero_mul, zero_mul]

end OneSided

end TopologyByExample.CoreSymmetry
