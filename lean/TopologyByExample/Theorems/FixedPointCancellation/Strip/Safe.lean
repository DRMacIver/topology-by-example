/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSupportedSpace
public import TopologyByExample.Theorems.FixedPointAvoidance

/-!
# Making a small postcomposition away from fixed points

Choose a supported perturbation where the displacement of the original
map is bounded away from zero. Then neither the fixed locus nor any of
its germs can change.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X : Type} [MetricSpace X] {U K : Set X}

/-- An open patch with a displacement bound sufficient for safety. -/
theorem safe_patch (f : X ≃ₜ X) (hu : IsOpen U) (hk : IsCompact K) (hs : K ⊆ U)
    (hf : ∀ x ∈ K, f x ≠ x) :
    ∃ (O : Set X) (ε : ℝ), IsOpen O ∧ K ⊆ O ∧ O ⊆ U ∧ 0 < ε ∧
      ∀ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x < ε) →
        (∀ x, H.map 1 (f x) = x ↔ f x = x) ∧
        ∀ x, f x = x → H.map 1 =ᶠ[𝓝 x] id := by
  obtain ⟨r, hr, hg⟩ := displacement_gap hk f.continuous hf
  let O := U ∩ {x | r / 2 < dist (f x) x}
  refine ⟨O, r / 2, hu.inter (isOpen_lt continuous_const (f.continuous.dist continuous_id)),
    fun x hx ↦ ⟨hs hx, (half_lt_self hr).trans_le (hg x hx)⟩, inter_subset_left,
    half_pos hr, fun H hH hd ↦ ?_⟩
  have he (x) (hx : f x = x) : H.map 1 =ᶠ[𝓝 x] id := by
    have hlt : dist (f x) x < r / 2 := by rw [hx, dist_self]; exact half_pos hr
    filter_upwards [(isOpen_lt (f.continuous.dist continuous_id) continuous_const).mem_nhds hlt]
      with y hy
    exact hH 1 y fun h ↦ (not_lt.mpr h.2.le) hy
  refine ⟨fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩, he⟩
  · have hn : x ∉ O := by
      intro hu
      have h := hd 1 (f x)
      rw [hx, dist_comm] at h
      exact (not_lt.mpr hu.2.le) h
    exact (H.map 1).injective (hx.trans (hH 1 x hn).symm)
  rw [hx]
  exact (he x hx).self_of_nhds

end TopologyByExample.FixedPointIndex.Cancellation
