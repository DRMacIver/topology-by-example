/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Correction
public import TopologyByExample.Theorems.FixedPointCancellation.Install
import TopologyByExample.Theorems.FixedPointCancellation.Linear
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Module

/-!
# Realizing a polygonal deformation of an affine germ

Nearby points of a regular segment admit small linear corrections in
both directions. Connectedness supplies a finite chain of changes;
each later one takes place inside the preceding affine neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {A B : E →ₗ[ℝ] E}

/-- Realize one small change, controlling every fixed point in the collar. -/
theorem Leg.short (h : Leg A B) {c : ℝ} (hc : 0 ≤ c) (hc' : 3 * c < 1)
    (hb : ∀ x, ‖correction h.left B x‖ ≤ c * ‖x‖) : Installs A B := by
  have : ProperSpace E := FiniteDimensional.proper ℝ E
  obtain ⟨g, hg, he, hs⟩ := linear_perturb_segment (correction h.left B) hc hc' hb
  refine Installs.of_unit hg (fun x hx ↦ ?_) (fun x hx ↦ ?_)
  · rw [he x hx, map_add, correction_apply, add_sub_cancel]
  obtain ⟨t, ht, h'⟩ := hs x
  rw [h', map_add, map_smul, correction_apply] at hx
  apply (h t ht).fixed
  rw [blend_apply]
  exact (show (1 - t) • A x + t • B x = A x + t • (B x - A x) by module).trans hx

/-- Realize a regular straight segment. -/
theorem Leg.installs (h : Leg A B) : Installs A B := by
  have h' : Installs (blend A B 0) (blend A B 1) := by
    refine isPreconnected_Icc.induction₂' (fun s t ↦ Installs (blend A B s) (blend A B t))
      ?_ (fun _ _ _ _ _ _ h₁ h₂ ↦ h₁.trans h₂) (left_mem_Icc.mpr zero_le_one)
        (right_mem_Icc.mpr zero_le_one)
    intro s hs
    filter_upwards [self_mem_nhdsWithin, (correction_small h hs).filter_mono nhdsWithin_le_nhds]
      with t ht hst
    have hleg := leg_sub h hs ht
    exact ⟨hleg.short (by norm_num) (by norm_num) hst,
      hleg.symm.short (by norm_num) (by norm_num) (correction_reverse (h s hs) (h t ht) hst)⟩
  rwa [blend_start, blend_finish] at h'

/-- The local homeomorphism replacement along any regular polygonal path. -/
theorem Connects.installs (h : Connects A B) : Installs A B := by
  unfold Connects at h
  induction h with
  | single hs => exact hs.installs
  | tail _ hs ih => exact ih.trans hs.installs

assert_standard_axioms Connects.installs

end TopologyByExample.FixedPointIndex.Cancellation
