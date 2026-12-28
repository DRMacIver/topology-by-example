/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Subdividing a cylinder into three bands

Parametrize the outer thirds toward the centre, and the middle third
from left to right. This makes the two outer bands use the same radial
coordinate on a collar.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

theorem continuous_prod_sigma {ι : Type} {A : ι → Type} [∀ i, TopologicalSpace (A i)]
    {f : X × (Σ i, A i) → Y} (h : ∀ i, Continuous fun z : X × A i ↦ f (z.1, ⟨i, z.2⟩)) :
    Continuous f := by
  let e : X × (Σ i, A i) ≃ₜ Σ i, A i × X :=
    (Homeomorph.prodComm _ _).trans Homeomorph.sigmaProdDistrib
  apply e.symm.isQuotientMap.continuous_iff.mpr
  exact continuous_sigma fun i ↦ (h i).comp continuous_swap

namespace Thirds

/-- Radius on the first third. -/
def lower : C(I, I) :=
  ⟨fun t ↦ ⟨t.val / 3, by constructor <;> linarith [t.property.1, t.property.2]⟩, by fun_prop⟩

/-- Angular parameter on the middle third. -/
def central : C(I, I) :=
  ⟨fun t ↦ ⟨(1 + t.val) / 3, by constructor <;> linarith [t.property.1, t.property.2]⟩,
    by fun_prop⟩

/-- Radius on the last third. -/
def upper : C(I, I) := ⟨fun t ↦ σ (lower t), by fun_prop⟩

theorem lower_val (t : I) : (lower t).val = t.val / 3 := rfl
theorem central_val (t : I) : (central t).val = (1 + t.val) / 3 := rfl
theorem upper_val (t : I) : (upper t).val = 1 - t.val / 3 := rfl

@[simp] theorem lower_zero : lower 0 = 0 := Subtype.ext (by rw [lower_val]; simp)
@[simp] theorem upper_zero : upper 0 = 1 := Subtype.ext (by rw [upper_val]; simp)
@[simp] theorem central_zero : central 0 = lower 1 :=
  Subtype.ext (by rw [central_val, lower_val]; simp)
@[simp] theorem central_one : central 1 = upper 1 :=
  Subtype.ext (by rw [central_val, upper_val]; simp; ring)

theorem cases_time (t : I) :
    (∃ s, t = lower s) ∨ (∃ s, t = central s) ∨ (∃ s, t = upper s) := by
  by_cases hl : 3 * t.val ≤ 1
  · refine Or.inl ⟨⟨3 * t.val, by constructor <;> linarith [t.property.1]⟩, Subtype.ext ?_⟩
    rw [lower_val]
    change _ = 3 * t.val / 3
    ring
  right
  by_cases hu : 3 * t.val ≤ 2
  · refine Or.inl ⟨⟨3 * t.val - 1, by constructor <;> linarith⟩, Subtype.ext ?_⟩
    rw [central_val]
    change _ = (1 + (3 * t.val - 1)) / 3
    ring
  refine Or.inr ⟨⟨3 - 3 * t.val, by constructor <;> linarith [t.property.2]⟩, Subtype.ext ?_⟩
  rw [upper_val]
  change _ = 1 - (3 - 3 * t.val) / 3
  ring

/-- Clamp a real coordinate to the interval. -/
def clip : C(ℝ, I) := ⟨projIcc 0 1 zero_le_one, continuous_projIcc⟩

@[simp] theorem clip_val (t : I) : clip t.val = t := projIcc_val zero_le_one t
@[simp] theorem clip_zero : clip 0 = 0 := clip_val 0
@[simp] theorem clip_one : clip 1 = 1 := clip_val 1

variable (l m r : C(I × X, Y)) (hl : ∀ x, l (1, x) = m (0, x))
  (hr : ∀ x, r (1, x) = m (1, x))

/-- Concatenate the three bands and reverse the last one. -/
def paste (hl : ∀ x, l (1, x) = m (0, x)) (hr : ∀ x, r (1, x) = m (1, x)) :
    C(I × X, Y) where
  toFun z :=
    if 3 * z.1.val ≤ 1 then l (clip (3 * z.1.val), z.2)
    else if 3 * z.1.val ≤ 2 then m (clip (3 * z.1.val - 1), z.2)
    else r (clip (3 - 3 * z.1.val), z.2)
  continuous_toFun := by
    apply continuous_if_le (by fun_prop) continuous_const (Continuous.continuousOn (by fun_prop))
    · apply Continuous.continuousOn
      apply continuous_if_le (by fun_prop) continuous_const
        (Continuous.continuousOn (by fun_prop)) (Continuous.continuousOn (by fun_prop))
      intro z h
      rw [h, show (2 : ℝ) - 1 = 1 by norm_num, show (3 : ℝ) - 2 = 1 by norm_num, clip_one, hr]
    intro z h
    rw [h, clip_one, ite_eq_left (by norm_num : (1 : ℝ) ≤ 2), sub_self, clip_zero, hl]

@[simp] theorem paste_lower (t : I) (x : X) :
    paste l m r hl hr (lower t, x) = l (t, x) := by
  have h : 3 * (lower t).val = t.val := by rw [lower_val]; ring
  simp only [paste, ContinuousMap.coe_mk, h, ite_eq_left t.property.2, clip_val]

@[simp] theorem paste_central (t : I) (x : X) :
    paste l m r hl hr (central t, x) = m (t, x) := by
  have h : 3 * (central t).val = 1 + t.val := by rw [central_val]; ring
  by_cases h0 : t = 0
  · rw [h0, central_zero, paste_lower, hl]
  have ht : 0 < t.val := lt_of_le_of_ne t.property.1 fun e ↦ h0 (Subtype.ext e.symm)
  simp only [paste, ContinuousMap.coe_mk, h, ite_eq_right (by linarith : ¬1 + t.val ≤ 1),
    ite_eq_left (by linarith [t.property.2] : 1 + t.val ≤ 2), add_sub_cancel_left, clip_val]

@[simp] theorem paste_upper (t : I) (x : X) :
    paste l m r hl hr (upper t, x) = r (t, x) := by
  have h : 3 * (upper t).val = 3 - t.val := by rw [upper_val]; ring
  by_cases h1 : t = 1
  · rw [h1, ← central_one, paste_central, hr]
  have ht : t.val < 1 := lt_of_le_of_ne t.property.2 fun e ↦ h1 (Subtype.ext e)
  simp only [paste, ContinuousMap.coe_mk, h, ite_eq_right (by linarith : ¬3 - t.val ≤ 1),
    ite_eq_right (by linarith : ¬3 - t.val ≤ 2), sub_sub_cancel, clip_val]

end Thirds

end TopologyByExample.CWOctagon
