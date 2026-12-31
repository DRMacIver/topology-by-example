/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BrownMonotoneEngulfing

/-!
# Compressing a chart while fixing a neighbourhood of its centre

A radial bend compresses any prescribed compactum in a chart into
a neighbourhood of the centre, keeping a smaller box unchanged.
Its support is contained in a compact subset of the chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {E X : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [MetricSpace X] {e : E → X} {K U : Set X}

open BrownMonotone in
/-- Move a compact subset of a chart into an arbitrary neighbourhood
of the centre, fixing a smaller neighbourhood pointwise. -/
theorem compress_chart_core (he : IsOpenEmbedding e)
    (hk : IsCompact K) (hs : K ⊆ range e) (hu : U ∈ 𝓝 (e 0)) :
    ∃ g : X ≃ₜ X, (∃ A, IsCompact A ∧ A ⊆ range e ∧ ∀ x ∉ A, g x = x) ∧
      MapsTo g K U ∧ g =ᶠ[𝓝 (e 0)] id := by
  have hc : IsCompact (e ⁻¹' K) := he.isEmbedding.isInducing.isCompact_preimage' hk hs
  obtain ⟨b, hb, hkb⟩ := hc.isBounded.subset_ball_lt 0 0
  obtain ⟨r, hr, hur⟩ := Metric.mem_nhds_iff.mp
    (he.continuous.continuousAt.preimage_mem_nhds hu)
  obtain ⟨c, hc₀, hc'⟩ := exists_between (lt_min hb hr)
  obtain ⟨hcb, hcr⟩ := lt_min_iff.mp hc'
  obtain ⟨a, ha, hac⟩ := exists_between hc₀
  let d := b + 1
  have hbd : b < d := lt_add_one _
  let σ := radialBend (E := E) a b c d ha.le (hac.trans hcb) hbd hac (hcb.trans hbd)
  have hσ (x : E) (hx : d ≤ ‖x‖) : σ x = x :=
    radialBend_eq_of_le_norm a b c d ha.le (hac.trans hcb) hbd hac (hcb.trans hbd) hx
  let u := he.isEmbedding.toHomeomorph
  let g := extendChartHomeomorph he.isOpen_range u.symm σ d hσ
  have hg (x : E) : g (e x) = e (σ x) := by
    have h := extendChartHomeomorph_apply he.isOpen_range u.symm σ d hσ (u x)
    rw [u.symm_apply_apply] at h
    exact h
  refine ⟨g, ⟨_, isCompact_chartClosedBall u.symm d, chartClosedBall_subset _ _,
    fun _ hx ↦ extendChartHomeomorph_eq_of_notMem he.isOpen_range u.symm σ d hσ hx⟩,
    fun y hy ↦ ?_, ?_⟩
  · obtain ⟨x, rfl⟩ := hs hy
    rw [hg]
    have hxc : ‖σ x‖ ≤ c :=
      (norm_radialBend_le_iff a b c d ha.le (hac.trans hcb) hbd hac (hcb.trans hbd) x).mpr
        (mem_ball_zero_iff.mp (hkb hy)).le
    exact hur (mem_ball_zero_iff.mpr (hxc.trans_lt hcr))
  filter_upwards [(he.isOpenMap _ isOpen_ball).mem_nhds
    (mem_image_of_mem e (mem_ball_self ha))] with y hy
  obtain ⟨x, hx, rfl⟩ := hy
  rw [hg]
  exact congrArg e (radialBend_eq_of_norm_le a b c d ha.le (hac.trans hcb) hbd hac
    (hcb.trans hbd) (mem_ball_zero_iff.mp hx).le)

/-- Compress any compact set towards a designated point in the chart,
leaving a smaller neighbourhood of the point unchanged. -/
theorem compress_chart_at (he : IsOpenEmbedding e) {o : X} (ho : o ∈ range e)
    (hk : IsCompact K) (hs : K ⊆ range e) (hu : U ∈ 𝓝 o) :
    ∃ g : X ≃ₜ X, (∃ A, IsCompact A ∧ A ⊆ range e ∧ ∀ x ∉ A, g x = x) ∧
      MapsTo g K U ∧ g =ᶠ[𝓝 o] id := by
  obtain ⟨p, rfl⟩ := ho
  let a := Homeomorph.addRight p
  have ha : IsOpenEmbedding (e ∘ a) := he.comp a.isOpenEmbedding
  have h₀ : (e ∘ a) 0 = e p := congrArg e (zero_add p)
  have hr : range (e ∘ a) = range e := a.surjective.range_comp e
  obtain ⟨g, hg, hmap, hid⟩ := compress_chart_core ha hk (hs.trans hr.ge) (h₀.symm ▸ hu)
  rw [hr] at hg
  rw [h₀] at hid
  exact ⟨g, hg, hmap, hid⟩

end TopologyByExample.FixedPointIndex
