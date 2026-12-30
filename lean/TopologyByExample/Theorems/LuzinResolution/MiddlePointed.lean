/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.MiddleAnchor
public import TopologyByExample.Theorems.LuzinResolution.MiddleBlend
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Ring

/-!
# Pointed contractions of the midpoint section

A rise depending on the basepoint places the whole space
in a parabolic region. The contraction of that region can
then finish at the basepoint without ever displacing it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

namespace Pointed

open scoped unitInterval

variable {E : Set ℝ}

variable (q : Section E)

/-- Reverse time in the second leg. -/
private theorem weight (s : I) : 1 - (s : ℝ) ∈ I :=
  ⟨sub_nonneg.mpr s.property.2, sub_le_self _ s.property.1⟩

private noncomputable def finish (a : I × Section E) : Section E :=
  ⟨_, canon E _ (good_blend (weight a.1) (near q a.2))⟩

private theorem finish_continuous : Continuous (finish q) := by
  refine continuous_near (fun a ↦ blend_near (weight a.1) (near q a.2)) ?_
  change Continuous (fun a : I × Section E ↦
    blend (1 - (a.1 : ℝ)) (lift q (1, a.2)).val q.val)
  have hc : Continuous fun a : I × Section E ↦ (lift q (1, a.2)).val :=
    continuous_subtypeVal.comp ((continuous_lift q).comp (continuous_const.prodMk continuous_snd))
  unfold blend mix
  fun_prop

private theorem finish_zero (p) : finish q (0, p) = lift q (1, p) := by
  apply separate
  change blend (1 - ((0 : I) : ℝ)) (lift q (1, p)).val q.val = _
  simp [blend, mix]

private theorem finish_one (p) : finish q (1, p) = q := by
  apply separate
  change blend (1 - ((1 : I) : ℝ)) (lift q (1, p)).val q.val = _
  simp [blend, mix]

private theorem finish_fixed (s : I) : finish q (s, q) = q := by
  apply separate
  change blend (1 - (s : ℝ)) (lift q (1, q)).val q.val = _
  rw [lift_fixed]
  have he (w a : ℝ) : mix w a a = a := by unfold mix; ring
  simp only [blend, he]

/-- At every point there is a contraction that fixes that point throughout. -/
theorem contracts : (ContinuousMap.id (Section E)).HomotopicRel
    (ContinuousMap.const (Section E) q) {q} := by
  let F : C(Section E, Section E) := ⟨fun p ↦ lift q (1, p),
    (continuous_lift q).comp (continuous_const.prodMk continuous_id)⟩
  have h : (ContinuousMap.id (Section E)).HomotopicRel F {q} := by
    refine ⟨⟨⟨⟨_, continuous_lift q⟩, lift_zero q, fun _ ↦ rfl⟩, ?_⟩⟩
    intro s p hp
    have he : p = q := hp
    subst p
    exact lift_fixed q s
  refine h.trans ⟨⟨⟨⟨_, finish_continuous q⟩, finish_zero q, finish_one q⟩, ?_⟩⟩
  intro s p hp
  have he : p = q := hp
  subst p
  exact (finish_fixed q s).trans (lift_fixed q 1).symm

end Pointed

end Midpoint

end TopologyByExample.LuzinResolution
