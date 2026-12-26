/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Theorems.Banach.Reflexivity.Dentability
import TopologyByExample.Theorems.Banach.Reflexivity.ExtremePoints

/-!
# The reflexive case of TBE-OP-0150

Weak compactness gives both the Krein–Milman and Radon–Nikodým properties
in reflexive spaces. The small slices in the latter condition are relatively
weakly open, giving the σ-fragmentability hypothesis of TBE-OP-3810.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Bornology
open TopologyByExample.Banach
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Resolved.BanachDentability

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The slice formulation of the Radon–Nikodým property in TBE-OP-0150. -/
theorem hasRNP_iff_small_slices :
    HasRNP E ↔ ∀ B : Set E, B.Nonempty → IsBounded B → HasSmallSlices B := by
  constructor
  · intro h B hn hb ε hε
    obtain ⟨f, a, hne, hd⟩ := h B hn (isBounded_iff_forall_norm_le.mp hb) ε hε
    exact ⟨f, a, hne, fun x hx hx' y hy hy' ↦ hd _ ⟨hx, hx'⟩ _ ⟨hy, hy'⟩⟩
  · intro h B hn hb ε hε
    obtain ⟨f, a, hne, hd⟩ := h B hn (isBounded_iff_forall_norm_le.mpr hb) ε hε
    exact ⟨f, a, hne, fun x hx y hy ↦ hd x hx.1 hx.2 y hy.1 hy.2⟩

/-- A reflexive space has the Radon–Nikodým property. -/
theorem hasRNP_of_reflexive (h : IsReflexive E) : HasRNP E :=
  hasRNP_iff_small_slices.mpr fun _ ↦ h.hasSmallSlices

/-- A reflexive space has the Krein–Milman property. -/
theorem hasKMP_of_reflexive (h : IsReflexive E) : HasKMP E := by
  intro C hC hc hb _ x hx ε hε
  have hcv : Convex ℝ C := by
    intro y hy z hz a b ha hb hab
    have hh := hc y hy z hz b hb ((le_add_of_nonneg_left ha).trans_eq hab)
    rwa [show 1 - b = a from sub_eq_iff_eq_add.mpr hab.symm] at hh
  have hmem : x ∈ closedConvexHull ℝ (C.extremePoints ℝ) :=
    (h.closedConvexHull_extremePoints hC hcv (isBounded_iff_forall_norm_le.mpr hb)).symm ▸ hx
  obtain ⟨n, w, e, hw, hw', he, hd⟩ := exists_fin_sum_of_mem_closedConvexHull hmem hε
  refine ⟨n, w, e, hw, hw', fun i ↦ ?_, hd⟩
  obtain ⟨hi, hex⟩ := mem_extremePoints.mp (he i)
  exact ⟨hi, fun y hy z hz hh ↦ hex y hy z hz ⟨_, _, one_half_pos, one_half_pos,
    by norm_num, hh⟩⟩

/-- In the reflexive case of TBE-OP-0150 both properties hold. -/
theorem op0150_of_reflexive (h : IsReflexive E) : HasKMP E ∧ HasRNP E :=
  ⟨hasKMP_of_reflexive h, hasRNP_of_reflexive h⟩

/-- Every space with the Radon–Nikodým property is σ-fragmentable, giving
the premise of TBE-OP-3810. -/
theorem isSigmaFragmentable_of_hasRNP (h : HasRNP E) : IsSigmaFragmentable E := by
  intro ε hε
  refine ⟨fun n ↦ closedBall 0 n, eq_univ_of_forall fun x ↦ ?_, fun n A hA hn ↦ ?_⟩
  · obtain ⟨n, hn⟩ := exists_nat_ge ‖x‖
    exact mem_iUnion.mpr ⟨n, mem_closedBall_zero_iff.mpr hn⟩
  obtain ⟨f, a, hne, hd⟩ := h A hn ⟨n, fun x hx ↦ mem_closedBall_zero_iff.mp (hA hx)⟩ ε hε
  have hc : Continuous fun y : WeakSpace ℝ E ↦ WeakSpace.pairing ℝ E y f := by fun_prop
  have ho := isOpen_lt (continuous_const (y := a)) hc
  exact ⟨{x | a < f x}, ho, hne, hd⟩

/-- Reflexive spaces meet the σ-fragmentability hypothesis of TBE-OP-3810. -/
theorem isSigmaFragmentable_of_reflexive (h : IsReflexive E) : IsSigmaFragmentable E :=
  isSigmaFragmentable_of_hasRNP (hasRNP_of_reflexive h)

end TopologyByExample.OpenProblems.Resolved.BanachDentability
