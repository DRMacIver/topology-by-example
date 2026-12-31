/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.CarmichaelStep
public import Mathlib.GroupTheory.GroupAction.Basic
public import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Set.Finite.Basic

/-!
# Faithfulness of the two-anchor presentation of the alternating group

The permutation action distinguishes the new cosets in each step.
The result applies directly to generators in a central extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Set Subgroup

namespace TopologyByExample.TriangleGroups

variable {Ω I E : Type*} [Group E] [DecidableEq Ω]

/-- Three-cycle with two distinguished letters, in the indicated order. -/
@[expose] def turn (o t i : Ω) : Perm Ω := swap o t * swap t i

theorem turn_last {o t i : Ω} : turn o t i i = o := by
  simp [turn]

theorem turn_inv_first {o t i : Ω} : (turn o t i)⁻¹ o = i :=
  by simp [turn]

private theorem fixes_outside (f : E →* Perm Ω) (a : I → E) (o t : Ω) (l : I → Ω)
    (h : ∀ i, f (a i) = turn o t (l i)) (hl : Function.Injective l)
    {s : Set I} {i : I} (hi : i ∉ s) (ho : l i ≠ o) (ht : l i ≠ t)
    {g : E} (hg : g ∈ closure (a '' s)) : f g (l i) = l i := by
  induction hg using closure_induction with
  | mem x hx =>
    obtain ⟨j, hj, rfl⟩ := hx
    have hij := hl.ne (ne_of_mem_of_not_mem hj hi).symm
    rw [h, turn, Perm.mul_apply, swap_apply_of_ne_of_ne ht hij,
      swap_apply_of_ne_of_ne ho ht]
  | one => simp
  | mul _ _ _ _ h₁ h₂ => rw [map_mul, Perm.mul_apply, h₂, h₁]
  | inv _ _ h₁ => rw [map_inv, Perm.inv_eq_iff_eq, h₁]

/-- If the letters satisfy the cubic and pairwise quadratic relations and
act by the indicated three-cycles, their action is faithful on the subgroup
they generate. -/
theorem carmichael_faithful (f : E →* Perm Ω) (a : I → E) (o t : Ω) (l : I → Ω)
    (h : ∀ i, f (a i) = turn o t (l i)) (hl : Function.Injective l)
    (ho : ∀ i, l i ≠ o) (ht : ∀ i, l i ≠ t)
    (h₃ : ∀ i, a i ^ 3 = 1) (h₂ : ∀ i j, i ≠ j → (a i * a j) ^ 2 = 1)
    {s : Set I} (hs : s.Finite) {g : E} (hg : g ∈ closure (a '' s)) (hfg : f g = 1) :
    g = 1 := by
  induction s, hs using Set.Finite.induction_on generalizing g with
  | empty => simpa using hg
  | @insert i s hi _ ih =>
    obtain ⟨w, hw, hw'⟩ := carmichael_step h₃ h₂ hi hg
    have e := fixes_outside f a o t l h hl hi (ho i) (ht i) hw
    have hgi : f g (l i) = l i := by rw [hfg]; rfl
    rcases hw' with rfl | rfl | rfl | ⟨j, hj, rfl⟩
    · exact ih hw hfg
    · rw [map_mul, Perm.mul_apply, e, h, turn_last] at hgi
      exact (ho i hgi.symm).elim
    · rw [map_mul, Perm.mul_apply, e, map_inv, Perm.inv_eq_iff_eq, h, turn_last] at hgi
      exact (ho i hgi).elim
    · rw [map_mul, Perm.mul_apply, e, map_mul, Perm.mul_apply, h, turn_last, map_inv, h,
        turn_inv_first] at hgi
      exact (hi (hl hgi ▸ hj)).elim

end TopologyByExample.TriangleGroups
