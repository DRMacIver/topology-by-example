/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Homogenize
public import Mathlib.Analysis.Normed.Operator.Banach
public import Mathlib.Analysis.Normed.Group.Quotient
public import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Quotient
import TopologyByExample.Theorems.Banach.Selection.Michael
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# The Bartle–Graves selection theorem

A bounded linear surjection between real Banach spaces has a continuous
homogeneous right inverse with a linear norm bound. For quotient maps
the bound can be any number strictly greater than one.

The open mapping theorem first gives small individual lifts. Michael's
selection theorem then provides a continuous choice bounded on the unit
ball. Taking its odd part and extending radially gives homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A strict bound on individual lifts yields a continuous homogeneous choice with
the corresponding weak bound. -/
theorem exists_continuous_homogeneous_section_of_open (q : E →L[ℝ] F) (ho : IsOpenMap q)
    {M : ℝ} (hl : ∀ y, ∃ x, q x = y ∧ ‖x‖ < M * max 1 ‖y‖) :
    ∃ s : F → E, Continuous s ∧ RightInverse s q ∧
      (∀ (r : ℝ) (y : F), s (r • y) = r • s y) ∧ ∀ y, ‖s y‖ ≤ M * ‖y‖ := by
  have h := isOpenMap_iff_lowerHemicontinuous.mp ho
  have hc : Continuous (fun y : F ↦ M * max 1 ‖y‖) :=
    continuous_const.mul (continuous_const.max continuous_norm)
  obtain ⟨s, hs, hm⟩ := exists_selection_near h
    (fun y ↦ (convex_singleton y).linear_preimage q.toLinearMap)
    (fun _ ↦ isClosed_singleton.preimage q.continuous) (continuous_const (y := (0 : E)))
    hc (fun y ↦ by
      obtain ⟨x, hx, hb⟩ := hl y
      exact ⟨x, hx, by rwa [dist_zero_right]⟩)
  have hb (y : F) (hy : ‖y‖ ≤ 1) : ‖s y‖ ≤ M := by
    simpa only [dist_zero_right, max_eq_left hy, mul_one] using (hm y).2
  have hb' := norm_oddPart_le hb
  exact ⟨_, continuous_radialExtension (continuous_oddPart hs) hb',
    rightInverse_radialExtension_oddPart s (fun y ↦ (hm y).1),
    radialExtension_oddPart_smul s, norm_radialExtension_le hb'⟩

/-- Quotient maps admit continuous homogeneous sections of bound arbitrarily close
to one. No assumption that the infimum in the quotient norm is attained is needed. -/
theorem exists_quotient_section (S : Submodule ℝ E) [IsClosed (S : Set E)] {M : ℝ}
    (hM : 1 < M) :
    ∃ s : (E ⧸ S) → E, Continuous s ∧ RightInverse s S.mkQ ∧
      (∀ (r : ℝ) (y : E ⧸ S), s (r • y) = r • s y) ∧ ∀ y, ‖s y‖ ≤ M * ‖y‖ := by
  refine exists_continuous_homogeneous_section_of_open S.mkQL S.isOpenMap_mkQ fun y ↦ ?_
  have h : ‖y‖ < M * max 1 ‖y‖ :=
    (le_max_right _ _).trans_lt (lt_mul_of_one_lt_left (lt_max_of_lt_left zero_lt_one) hM)
  obtain ⟨x, hx, hb⟩ := Submodule.Quotient.norm_mk_lt y (sub_pos.mpr h)
  exact ⟨x, hx, by rwa [add_sub_cancel] at hb⟩

variable [CompleteSpace F]

/-- Bartle–Graves. A surjective bounded linear map between Banach spaces has
a continuous, real-homogeneous, linearly bounded right inverse. -/
theorem exists_continuous_homogeneous_section (q : E →L[ℝ] F) (hq : Surjective q) :
    ∃ s : F → E, Continuous s ∧ RightInverse s q ∧
      (∀ (r : ℝ) (y : F), s (r • y) = r • s y) ∧ ∃ C > 0, ∀ y, ‖s y‖ ≤ C * ‖y‖ := by
  obtain ⟨M, hM, hl⟩ := q.exists_preimage_norm_le hq
  have h (y : F) : ∃ x, q x = y ∧ ‖x‖ < (M + 1) * max 1 ‖y‖ := by
    obtain ⟨x, hx, hb⟩ := hl y
    exact ⟨x, hx, hb.trans_lt ((mul_le_mul_of_nonneg_left (le_max_right _ _) hM.le).trans_lt
      (mul_lt_mul_of_pos_right (lt_add_one _) (lt_max_of_lt_left zero_lt_one)))⟩
  obtain ⟨s, hs, hr, hm, hb⟩ := exists_continuous_homogeneous_section_of_open q (q.isOpenMap hq) h
  exact ⟨s, hs, hr, hm, M + 1, by positivity, hb⟩

/-- The continuous homogeneous form of the nonlinear right inverse. -/
theorem exists_continuous_nonlinearRightInverse (q : E →L[ℝ] F) (hq : Surjective q) :
    ∃ s : q.NonlinearRightInverse, Continuous s ∧ ∀ (r : ℝ) (y : F), s (r • y) = r • s y := by
  obtain ⟨s, hs, hr, hm, C, hC, hb⟩ := exists_continuous_homogeneous_section q hq
  exact ⟨⟨s, ⟨C, hC.le⟩, hb, hr⟩, hs, hm⟩

end TopologyByExample.Banach
