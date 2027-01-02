/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SharpGraphs.Base
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.CharZero.Defs
public import Mathlib.Algebra.Field.Rat
public import Mathlib.Analysis.Normed.Group.Defs
import Mathlib.Data.Rat.Encodable

/-!
# Fields with the trivial norm

Every field carries the norm that is one at all nonzero elements. We use it for the fields with
two and three elements and for the rational numbers.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SharpGraphs

/-- A copy of a field, which will carry the trivial norm. -/
def Triv (k : Type) : Type := k

namespace Triv

variable (k : Type) [Field k]

instance : Field (Triv k) := inferInstanceAs (Field k)
instance [Countable k] : Countable (Triv k) := inferInstanceAs (Countable k)
instance [CharZero k] : CharZero (Triv k) := inferInstanceAs (CharZero k)

/-- The trivial norm of the additive group. -/
def groupNorm : AddGroupNorm (Triv k) := by
  classical
  exact
  { toFun := fun x ↦ if x = 0 then 0 else 1
    map_zero' := by simp
    add_le' := fun x y ↦ by
      by_cases hx : x = 0
      · simp [hx]
      by_cases hy : y = 0
      · simp [hy]
      simp only [ite_eq_right hx, ite_eq_right hy]
      split <;> norm_num
    neg' := fun x ↦ by simp
    eq_zero_of_map_eq_zero' := fun x ↦ by simp }

theorem groupNorm_eq_one {x : Triv k} (h : x ≠ 0) : groupNorm k x = 1 := by
  classical exact ite_eq_right h

instance : NormedField (Triv k) :=
  let : NormedAddCommGroup (Triv k) := (groupNorm k).toNormedAddCommGroup
  { (inferInstance : Field (Triv k)), (inferInstance : NormedAddCommGroup (Triv k)) with
    norm_mul := fun x y ↦ by
      change groupNorm k (x * y) = groupNorm k x * groupNorm k y
      by_cases hx : x = 0
      · simp [hx, map_zero]
      by_cases hy : y = 0
      · simp [hy, map_zero]
      rw [groupNorm_eq_one k hx, groupNorm_eq_one k hy, groupNorm_eq_one k (mul_ne_zero hx hy),
        _root_.mul_one] }

instance : TrivialNorm (Triv k) := ⟨fun _ h ↦ groupNorm_eq_one k h⟩

instance : CompleteSpace (Triv k) := by
  refine Metric.complete_of_cauchySeq_tendsto fun u hu ↦ ?_
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff'.mp hu 1 one_pos
  refine ⟨u N, tendsto_const_nhds.congr' ?_⟩
  filter_upwards [eventually_ge_atTop N] with n hn
  by_contra h
  have h1 := hN n hn
  rw [dist_eq_norm, TrivialNorm.norm_eq_one _ (sub_ne_zero.mpr (Ne.symm h))] at h1
  exact lt_irrefl _ h1

end Triv

instance : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩

/-- The field with two elements. -/
abbrev F₂ : Type := Triv (ZMod 2)

/-- The field with three elements. -/
abbrev F₃ : Type := Triv (ZMod 3)

/-- The rational numbers with the trivial norm. -/
abbrev FQ : Type := Triv ℚ

theorem F₂.two_eq_zero : (2 : F₂) = 0 := by
  change (2 : ZMod 2) = 0
  decide

theorem F₂.eq_one : ∀ t : F₂, t ≠ 0 → t = 1 := by
  change ∀ t : ZMod 2, t ≠ 0 → t = 1
  decide

theorem F₃.three_eq_zero : ((3 : ℕ) : F₃) = 0 := by
  change ((3 : ℕ) : ZMod 3) = 0
  decide

/-- The field with two elements has positive characteristic. -/
theorem F₂.exists_natCast_eq_zero : ∃ n : ℕ, 0 < n ∧ (n : F₂) = 0 :=
  ⟨2, two_pos, F₂.two_eq_zero⟩

/-- The field with three elements has positive characteristic. -/
theorem F₃.exists_natCast_eq_zero : ∃ n : ℕ, 0 < n ∧ (n : F₃) = 0 :=
  ⟨3, three_pos, F₃.three_eq_zero⟩

theorem F₃.two_ne_zero : (2 : F₃) ≠ 0 := by
  change (2 : ZMod 3) ≠ 0
  decide

end TopologyByExample.SharpGraphs
