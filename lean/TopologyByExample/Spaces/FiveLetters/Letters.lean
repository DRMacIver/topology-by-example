/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Fintype.Basic

/-!
# Three-fold transitivity on five letters

A three-cycle and a product of two transpositions give a five-cycle.
The stabiliser of two letters already contains a three-cycle on the
other three. These words suffice to transport any ordered triple.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Function

namespace TopologyByExample.FiveLetters

/-- The five sheets of the covering. -/
abbrev Letter := Fin 5

/-- A three-cycle. -/
def spin : Perm Letter where
  toFun := ![2, 1, 4, 3, 0]
  invFun := ![4, 1, 0, 3, 2]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- A double transposition fixing the last letter. -/
def flip : Perm Letter where
  toFun := ![1, 0, 3, 2, 4]
  invFun := ![1, 0, 3, 2, 4]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- A full cycle on the five letters. -/
def cycle : Perm Letter := spin * flip

/-- A three-cycle fixing the ordered pair (4,0). -/
def pivot : Perm Letter := spin * cycle ^ 2 * spin

theorem flip_twice : flip * flip = 1 := by
  apply Equiv.ext
  decide +kernel

theorem turn_first : ∀ i : Letter, ∃ a : Fin 5, (cycle ^ a.val) 4 = i := by
  decide +kernel

theorem turn_second : ∀ i : Letter, i ≠ 4 → i ≠ 0 →
    ∃ b : Fin 3, ((pivot ^ b.val) * flip) 4 = 4 ∧ ((pivot ^ b.val) * flip) 0 = i := by
  decide +kernel

theorem turn_third : ∀ i : Letter, i ≠ 4 → i ≠ 0 →
    ∃ c : Fin 3, (pivot ^ c.val) 4 = 4 ∧ (pivot ^ c.val) 0 = 0 ∧ (pivot ^ c.val) 2 = i := by
  decide +kernel

variable {Γ : Type*} [Group Γ] (ρ : Γ →* Perm Letter)

/-- Two specified permutations are realised by the representation. -/
def Rich : Prop := (∃ a, ρ a = spin) ∧ ∃ b, ρ b = flip

namespace Rich

variable {ρ} (h : Rich ρ)
include h

theorem first (i : Letter) : ∃ g, ρ g 4 = i := by
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ := h
  obtain ⟨j, hj⟩ := turn_first i
  exact ⟨(a * b) ^ j.val, by rw [map_pow, map_mul, ha, hb]; exact hj⟩

theorem pivot_image : ∃ g, ρ g = pivot := by
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ := h
  exact ⟨a * (a * b) ^ 2 * a, by rw [map_mul, map_mul, map_pow, map_mul, ha, hb]; rfl⟩

theorem second (i : Letter) (hi : i ≠ 4) : ∃ g, ρ g 4 = 4 ∧ ρ g 0 = i := by
  by_cases h₀ : i = 0
  · exact ⟨1, by rw [map_one, h₀]; exact ⟨rfl, rfl⟩⟩
  obtain ⟨v, hv⟩ := h.pivot_image
  obtain ⟨b, hb⟩ := h.2
  obtain ⟨k, hk⟩ := turn_second i hi h₀
  exact ⟨v ^ k.val * b, by rw [map_mul, map_pow, hv, hb]; exact hk⟩

theorem pair (i j : Letter) (hij : j ≠ i) : ∃ g, ρ g 4 = i ∧ ρ g 0 = j := by
  obtain ⟨a, ha⟩ := h.first i
  obtain ⟨b, hb, hc⟩ := h.second ((ρ a).symm j) (by rwa [Ne, Equiv.symm_apply_eq, ha])
  exact ⟨a * b, by rw [map_mul, Perm.mul_apply, Perm.mul_apply, hb, ha, hc,
    Equiv.apply_symm_apply]; exact ⟨rfl, rfl⟩⟩

theorem triple (i j k : Letter) (hij : j ≠ i) (hik : k ≠ i) (hjk : k ≠ j) :
    ∃ g, ρ g 4 = i ∧ ρ g 0 = j ∧ ρ g 2 = k := by
  obtain ⟨a, ha, hb⟩ := h.pair i j hij
  obtain ⟨v, hv⟩ := h.pivot_image
  obtain ⟨n, h₁, h₂, h₃⟩ := turn_third ((ρ a).symm k)
    (by rwa [Ne, Equiv.symm_apply_eq, ha]) (by rwa [Ne, Equiv.symm_apply_eq, hb])
  refine ⟨a * v ^ n.val, ?_⟩
  rw [map_mul, map_pow, hv, Perm.mul_apply, Perm.mul_apply, Perm.mul_apply,
    h₁, h₂, h₃, Equiv.apply_symm_apply]
  exact ⟨ha, hb, rfl⟩

end Rich

end TopologyByExample.FiveLetters
