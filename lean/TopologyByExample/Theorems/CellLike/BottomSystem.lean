/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ValuesKernel
public import TopologyByExample.Theorems.CellLike.LoopedResolution

/-!
# Splitting off the bottom generator in cohomology

At the start of the resolution the differential covers all
degrees above m and vanishes in lower degrees. The full family
of operations therefore splits as this image plus the unit
operation in degree m.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Syzygy

open Generators

variable {m : ℕ} {T : Syzygy}

theorem degree_singleton (x : (one m).V m) : x = 0 ∨ x = (one m).gen () := by
  rcases SqOp.diagonal (x ()) with h | h
  · exact Or.inl (funext fun i ↦ by cases i; exact h)
  · exact Or.inr (funext fun i ↦ by cases i; rw [gen_self]; exact h)

theorem generator_ne_zero (m : ℕ) : (one m).universal.gen.val () ≠ 0 := by
  intro h
  have he := (one m).universal_injective m
    (h.trans (map_zero ((one m).universal.val m)).symm)
  have ht := congrFun he ()
  rw [gen_self] at ht
  exact SqOp.id_ne_zero m ht

theorem generator_independent (m n : ℕ) : (one m).universal.gen.Independent n := by
  intro s _ h
  by_contra he
  obtain ⟨i, hi⟩ := Finset.ne_empty_iff_nonempty.mp he
  cases i
  have hs : s = {()} := Finset.ext (fun i ↦ by cases i; simp [hi])
  rw [hs, Family.total_singleton] at h
  exact generator_ne_zero m h

theorem generator_low (n : ℕ) (h : n ≤ m) :
    (one m).universal.gen.span n = LinearMap.range ((one m).universal.val n) := by
  apply le_antisymm
  · apply Family.span_le
    intro i hi
    rw [← hi]
    exact ⟨(one m).gen i, rfl⟩
  · rintro _ ⟨x, rfl⟩
    rcases h.eq_or_lt with rfl | hl
    · rcases degree_singleton x with rfl | rfl
      · rw [map_zero]
        exact Submodule.zero_mem _
      · exact (one n).universal.gen.val_mem ()
    · rw [vanish (fun _ ↦ hl) x, map_zero]
      exact Submodule.zero_mem _

theorem generator_high (n : ℕ) (h : m < n) : (one m).universal.gen.span n = ⊥ := by
  apply bot_unique
  apply Family.span_le
  intro i hi
  exact (h.ne hi).elim

variable (u : (first m).Link T)

/-- The first stage realization of the incoming relations. -/
abbrev Link.realization := (one m).universal.pre u.map

theorem Link.low (n : ℕ) (h : n ≤ m) : LinearMap.range (u.realization.val n) = ⊥ := by
  apply bot_unique
  rintro _ ⟨x, rfl⟩
  have hx := (u.image (x := u.map.atDegree n x)).mp ⟨x, rfl⟩
  change u.map.atDegree n x ∈
    ((Stable.ker (0 : (one m).Map empty)).truncate (m + 1)).part n at hx
  rw [Stable.trunc_below _ (Nat.lt_succ_of_le h), Submodule.mem_bot] at hx
  rw [realization, Values.pre_val, hx, map_zero]
  exact Submodule.zero_mem _

theorem Link.high (n : ℕ) (h : m < n) :
    LinearMap.range (u.realization.val n) = LinearMap.range ((one m).universal.val n) := by
  apply le_antisymm
  · rintro _ ⟨x, rfl⟩
    exact ⟨u.map.atDegree n x, rfl⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨y, rfl⟩ := u.initial n h x (by rw [Map.zero_at])
    exact ⟨y, rfl⟩

theorem Link.free (hm : 0 < m) : u.realization.FreeOver (one m).universal.gen.simple := by
  intro I V he hv
  apply Family.simple_of_joint
  apply free_basis (P := one m) (fun _ ↦ hm)
  · intro n
    rw [Family.span_joint, he]
    rcases le_or_gt n m with h | h
    · rw [u.low n h, sup_bot_eq, generator_low n h]
    · rw [u.high n h, generator_high n h, bot_sup_eq]
  · intro n
    apply Family.joint_independent _ _ (generator_independent m n) (hv n)
    rw [he]
    rcases le_or_gt n m with h | h
    · rw [u.low n h]
      exact disjoint_bot_right
    · rw [generator_high n h]
      exact disjoint_bot_left

end Syzygy

end TopologyByExample.CellLike
