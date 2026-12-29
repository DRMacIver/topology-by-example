/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Circle
public import TopologyByExample.Theorems.FixedPointRadial
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.Maps.Proper.CompactlyGenerated

/-!
# Changing angles by a family of circle maps

A continuous family of circle homeomorphisms parametrised by the
radius gives a norm-preserving homeomorphism of the entire plane.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric NormedSpace Function Topology

namespace TopologyByExample.FixedPointIndex.Surface

/-- Unit direction, with an arbitrary choice at zero. -/
def ray (z : ℂ) : Circle := direction z

theorem ray_apply {z : ℂ} (hz : z ≠ 0) : (ray z : ℂ) = NormedSpace.normalize z :=
  direction_val hz

theorem ray_smul (z : ℂ) : ‖z‖ • (ray z : ℂ) = z := by
  by_cases hz : z = 0
  · simp [hz]
  rw [ray_apply hz, norm_smul_normalize]

theorem ray_eq {r : ℝ} (hr : 0 < r) (z : Circle) : ray (r • (z : ℂ)) = z := by
  apply Circle.coe_injective
  rw [ray_apply (smul_ne_zero hr.ne' z.coe_ne_zero), normalize_smul_of_pos hr,
    normalize_eq_self_of_norm_eq_one (Circle.norm_coe _)]

theorem continuousAt_ray {z : ℂ} (hz : z ≠ 0) : ContinuousAt ray z :=
  continuousAt_direction hz

/-- Apply the indicated circle map at each positive radius, fixing zero. -/
def radialLift (F : ℝ → Circle → Circle) (z : ℂ) := ‖z‖ • (F ‖z‖ (ray z) : ℂ)

variable {F : ℝ → Circle → Circle}

theorem norm_radialLift (F : ℝ → Circle → Circle) (z : ℂ) : ‖radialLift F z‖ = ‖z‖ := by
  simp [radialLift]

theorem continuous_radialLift (hc : Continuous (fun p : ℝ × Circle ↦ F p.1 p.2)) :
    Continuous (radialLift F) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  by_cases hz : z = 0
  · subst z
    rw [ContinuousAt, show radialLift F 0 = 0 by simp [radialLift],
      tendsto_zero_iff_norm_tendsto_zero]
    simpa [norm_radialLift] using continuous_norm.tendsto (0 : ℂ)
  have h := hc.continuousAt.comp
    (continuous_norm.continuousAt.prodMk (continuousAt_ray hz))
  exact continuous_norm.continuousAt.smul (continuous_subtypeVal.continuousAt.comp h)

theorem bijective_radialLift (hb : ∀ r, Bijective (F r)) : Bijective (radialLift F) := by
  constructor
  · intro z w h
    have hn : ‖z‖ = ‖w‖ := by simpa [norm_radialLift] using congrArg norm h
    by_cases hz : z = 0
    · rw [hz, norm_zero] at hn
      exact hz.trans (norm_eq_zero.mp hn.symm).symm
    unfold radialLift at h
    rw [← hn] at h
    have he := (hb ‖z‖).1 (Circle.coe_injective
      ((smul_right_injective ℂ (norm_ne_zero_iff.mpr hz)) h))
    exact (ray_smul z).symm.trans (by rw [hn, he, ray_smul])
  · intro z
    by_cases hz : z = 0
    · exact ⟨0, by simp [hz, radialLift]⟩
    obtain ⟨w, hw⟩ := (hb ‖z‖).2 (ray z)
    refine ⟨‖z‖ • (w : ℂ), ?_⟩
    have hn : ‖‖z‖ • (w : ℂ)‖ = ‖z‖ := by simp
    rw [radialLift, hn, ray_eq (norm_pos_iff.mpr hz), hw, ray_smul]

theorem homeomorph_radialLift (hc : Continuous (fun p : ℝ × Circle ↦ F p.1 p.2))
    (hb : ∀ r, Bijective (F r)) : IsHomeomorph (radialLift F) := by
  have h := continuous_radialLift hc
  have hp : IsProperMap (radialLift F) := by
    refine isProperMap_iff_isCompact_preimage.mpr ⟨h, fun K hk ↦ ?_⟩
    obtain ⟨r, hr⟩ := hk.isBounded.subset_closedBall (0 : ℂ)
    refine (isCompact_closedBall 0 r).of_isClosed_subset (hk.isClosed.preimage h) ?_
    intro x hx
    simpa [mem_closedBall_zero_iff, norm_radialLift] using hr (show radialLift F x ∈ K from hx)
  exact isHomeomorph_iff_continuous_isClosedMap_bijective.mpr
    ⟨h, hp.isClosedMap, bijective_radialLift hb⟩

end TopologyByExample.FixedPointIndex.Surface
