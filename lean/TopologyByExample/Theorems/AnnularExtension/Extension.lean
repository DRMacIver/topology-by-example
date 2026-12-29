/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Image
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Filling an annular homeomorphism

A close open embedding of an annulus in a proper real normed space
extends across the central hole after a change on a smaller annulus.
The extension fixes the centre and has two-sided control on its image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex

open CollarFill

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]

/-- The shell filling, including the value at the origin, is open on its domain. -/
theorem open_restrict_fill {h : OpenPartialHomeomorph E E} {k : E ≃ₜ E}
    (hk : Shrink h k) (hh : Small h) :
    IsOpenMap ((ball 0 10).domRestrict (fill h k)) := by
  apply isOpenMap_iff_nhds_le.mpr
  intro x
  change 𝓝 (fill h k x.val) ≤ map (fill h k ∘ Subtype.val) (𝓝 x)
  rw [← map_map, isOpen_ball.isOpenEmbedding_subtypeVal.map_nhds_eq]
  by_cases he : x.val = 0
  · rw [he]
    exact hk.open_zero hh
  · exact (hk.map_nhds hh he (mem_ball_zero_iff.mp x.property)).ge

/-- Fill a small perturbation of the identity on a thick annulus by an
open partial homeomorphism of the entire ball, retaining the outer collar. -/
theorem fill_annulus (h : OpenPartialHomeomorph E E)
    (hh : ∀ x, 1 < ‖x‖ → ‖x‖ < 10 → x ∈ h.source ∧ dist (h x) x < 1 / 10) :
    ∃ H : OpenPartialHomeomorph E E, H.source = ball 0 10 ∧ H 0 = 0 ∧
      (∀ x, 6 ≤ ‖x‖ → ‖x‖ < 10 → H x = h x) ∧
      MapsTo H (ball 0 8) (ball 0 9) ∧ ball 0 7 ⊆ H '' ball 0 8 := by
  obtain ⟨k, hk⟩ := Small.exists_shrink hh
  let p := (hk.injOn hh).toPartialEquiv (fill h k) (ball 0 10)
  let H := OpenPartialHomeomorph.ofContinuousOpenRestrict p (hk.continuousOn hh)
    (open_restrict_fill hk hh) isOpen_ball
  exact ⟨H, rfl, fill_zero h k, fun _ hx _ ↦ fill_collar h k hx, hk.mapsTo hh, hk.covers hh⟩

assert_standard_axioms fill_annulus

end TopologyByExample.FixedPointIndex
