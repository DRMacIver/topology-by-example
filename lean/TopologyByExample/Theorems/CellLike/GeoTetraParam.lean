/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GeoTriangleParam
public import TopologyByExample.Theorems.CellLike.GeoJoin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-!
# Quotient coordinates on a tetrahedron

The join map is surjective. Away from the two opposite
edges it is one-to-one, and only one edge parameter is
forgotten at either end.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord McCord.Realization

namespace Geo

theorem tetra_surj (z : Geo 4) : ∃ s x y, tetra s x y = z := by
  have he := z.sum_weight
  rw [Fin.sum_univ_four] at he
  obtain ⟨x, h₀, h₁⟩ := split_mass _ _ (z.weight_nonneg 0) (z.weight_nonneg 1)
  obtain ⟨y, h₂, h₃⟩ := split_mass _ _ (z.weight_nonneg 2) (z.weight_nonneg 3)
  let s : I := ⟨z.weight 2 + z.weight 3, add_nonneg (z.weight_nonneg _) (z.weight_nonneg _),
    by linarith [z.weight_nonneg 0, z.weight_nonneg 1]⟩
  have hs : 1 - (s : ℝ) = z.weight 0 + z.weight 1 := by
    change 1 - (z.weight 2 + z.weight 3) = _
    linarith
  refine ⟨s, x, y, ext ?_⟩
  intro i
  fin_cases i
  · change (1 - (s : ℝ)) * (1 - x) = z.weight 0
    rwa [hs]
  · change (1 - (s : ℝ)) * x = z.weight 1
    rwa [hs]
  · exact h₂
  · exact h₃

theorem tetra_fiber {s x y s' x' y' : I} (h : tetra s x y = tetra s' x' y') :
    s = s' ∧ (s = 0 ∨ s = 1 ∨ x = x' ∧ y = y') := by
  have e₂ : (s : ℝ) * (1 - y) = (s' : ℝ) * (1 - y') := congrArg (fun z ↦ z.weight 2) h
  have e₃ : (s : ℝ) * y = (s' : ℝ) * y' := congrArg (fun z ↦ z.weight 3) h
  have hs : s = s' := Subtype.ext (by linarith)
  subst s'
  by_cases he : s = 0 ∨ s = 1
  · exact ⟨rfl, (or_assoc.symm).mpr (Or.inl he)⟩
  have h₀ : (s : ℝ) ≠ 0 := fun e ↦ he (.inl (Subtype.ext e))
  have h₁ : 1 - (s : ℝ) ≠ 0 :=
    sub_ne_zero.mpr fun e ↦ he (.inr (Subtype.ext e.symm))
  have e₁ : (1 - (s : ℝ)) * x = (1 - (s : ℝ)) * x' := congrArg (fun z ↦ z.weight 1) h
  exact ⟨rfl, .inr (.inr ⟨Subtype.ext (mul_left_cancel₀ h₁ e₁),
    Subtype.ext (mul_left_cancel₀ h₀ e₃)⟩)⟩

theorem tetra_front (x y : I) : tetra 0 x y = face 2 (alt 0 x) := by
  rw [← tetra_top]
  apply ext
  intro i
  rw [tetra_weight, tetra_weight]
  simp

theorem tetra_back (x y : I) : tetra 1 x y = face 0 (tri 1 y) := by
  rw [← tetra_right]
  apply ext
  intro i
  rw [tetra_weight, tetra_weight]
  simp

end Geo

end TopologyByExample.CellLike
