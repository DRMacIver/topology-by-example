/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ShearGroup.WordTopology
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.NormNum

/-!
# One-parameter elementary subgroups

A single shear traces a nonconstant continuous path, and every nontrivial
homomorphic image detects one of the shears.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ShearGroup

open TopologicalSpace

variable {i j : ℕ}

theorem shear_mem (h : i ≠ j) (a : ℝ) : shear h a ∈ elementary := by
  obtain ⟨n, hn⟩ := exists_nat_gt |a|
  have h₀ : (0 : ℝ) < n := lt_of_le_of_lt (abs_nonneg a) hn
  have hp : a / n ∈ Icc (-1 : ℝ) 1 := by
    apply abs_le.mp
    rw [abs_div, abs_of_pos h₀]
    exact (div_le_one h₀).mpr hn.le
  refine ⟨.gen ⟨(i,j), h⟩ n, fun _ ↦ ⟨_, hp⟩, ?_⟩
  change shear h (n * (a / n)) = shear h a
  rw [mul_div_cancel₀ _ h₀.ne']

/-- An elementary shear as a member of the group. -/
def letter (h : i ≠ j) (a : ℝ) : G := (⟨shear h a, shear_mem h a⟩ : ↥elementary)

theorem rep_letter (h : i ≠ j) (a : ℝ) : rep (letter h a) = shear h a := rfl

theorem letter_zero (h : i ≠ j) : letter h 0 = 1 := by
  apply rep_injective
  ext x k
  rw [map_one, rep_letter]
  by_cases e : k = i <;> simp [shear_apply, e]

theorem path (h : i ≠ j) : Continuous (fun t : unitInterval ↦ letter h t) := by
  let p (t : unitInterval) : P := fun _ ↦ ⟨t, (by norm_num : (-1 : ℝ) ≤ 0).trans t.property.1,
    t.property.2⟩
  have hp : Continuous p := continuous_pi fun _ ↦ continuous_subtypeVal.subtype_mk _
  refine ((probe_final.continuous (.gen ⟨(i,j),h⟩ 1)).comp hp).congr ?_
  intro t
  apply rep_injective
  change shear h ((1 : ℕ) * (t : ℝ)) = shear h t
  simp

theorem not_td : ¬ TotallyDisconnectedSpace G := by
  intro ht
  have h : (0 : ℕ) ≠ 1 := by decide
  have e := (isPreconnected_range (path h)).subsingleton (mem_range_self 0) (mem_range_self 1)
  have hx := congrArg (fun g ↦ rep g (fun _ ↦ 1) 0) e
  norm_num [rep_letter, shear_apply] at hx

theorem detected {H : Type} [Group H] (φ : G →* H) (h : ∃ x, φ x ≠ 1) :
    ∃ (i j : ℕ) (hij : i ≠ j) (a : ℝ), φ (letter hij a) ≠ 1 := by
  by_contra! h'
  obtain ⟨x, hx⟩ := h
  obtain ⟨w, p, rfl⟩ := probe_final.cover x
  apply hx
  clear hx
  induction w generalizing p with
  | one => exact map_one φ
  | gen i n => exact h' i.val.1 i.val.2 i.property _
  | inv w ih =>
    change φ ((probe w p)⁻¹) = 1
    rw [map_inv, ih, inv_one]
  | mul w v ih jh =>
    change φ (probe w (branch false p) * probe v (branch true p)) = 1
    rw [map_mul, ih, jh, one_mul]

end TopologyByExample.OpenProblems.Resolved.ShearGroup
