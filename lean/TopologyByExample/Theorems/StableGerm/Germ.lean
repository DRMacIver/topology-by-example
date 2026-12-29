/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointGermTransport
public import TopologyByExample.Theorems.FixedPointIsotopyChart
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compact models for germs in a chart

A compactly supported coordinate homeomorphism models a germ of a map whose
value stays inside the chart. At fixed points this condition is equivalent
to realisability inside every neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology Metric

namespace TopologyByExample.FixedPointIndex

variable {X V : Type} [NormedAddCommGroup V] {e : V → X}
    {x : V} {f g : X → X}

/-- The chart expression agrees near the indicated point with a compactly
supported homeomorphism of the coordinate space. -/
@[expose] def ChartGerm (e : V → X) (f : X → X) (x : V) : Prop :=
  ∃ H : V ≃ₜ V, (∃ K, IsCompact K ∧ ∀ z ∉ K, H z = z) ∧
    ∀ᶠ v in 𝓝 x, e (H v) = f (e v)

theorem ChartGerm.mem_range (h : ChartGerm e f x) : f (e x) ∈ range e := by
  obtain ⟨H, -, h⟩ := h
  exact ⟨H x, h.self_of_nhds⟩

theorem ChartGerm.isOpen (e : V → X) (f : X → X) :
    IsOpen {x | ChartGerm e f x} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨H, hk, h⟩
  exact h.eventually_nhds.mono fun y hy ↦ ⟨H, hk, hy⟩

/-- Composing two models gives a model of the composite. -/
theorem ChartGerm.comp (hf : ChartGerm e f x)
    (hg : ∀ y, e y = f (e x) → ChartGerm e g y) : ChartGerm e (g ∘ f) x := by
  obtain ⟨F, ⟨K, hk, h₁⟩, hf'⟩ := hf
  obtain ⟨G, ⟨L, hl, h₂⟩, hg'⟩ := hg _ hf'.self_of_nhds
  refine ⟨F.trans G, ⟨K ∪ L, hk.union hl, fun z hz ↦ ?_⟩, ?_⟩
  · change G (F z) = z
    rw [h₁ _ (fun h ↦ hz (.inl h)), h₂ _ (fun h ↦ hz (.inr h))]
  filter_upwards [hf', (F.continuous.tendsto x).eventually hg'] with z hz hz'
  exact hz'.trans (congrArg g hz)

variable [MetricSpace X] [ProperSpace V]

/-- At a fixed point, arbitrary local realisations yield a compact model
in every chart about the point. -/
theorem CanLocalize.chartGerm (h : CanLocalize f (e x)) (he : IsOpenEmbedding e) :
    ChartGerm e f x := by
  have hu : e '' closedBall x 1 ∈ 𝓝 (e x) := by
    rw [← he.map_nhds_eq]
    exact Filter.mem_map.mpr <| Filter.mem_of_superset (closedBall_mem_nhds x one_pos)
      (fun _ hz ↦ mem_image_of_mem _ hz)
  obtain ⟨H, hH, hf⟩ := h _ hu
  obtain ⟨G, hk, hG⟩ := restrict_to_chart he
    ((isCompact_closedBall x 1).image he.continuous) (image_subset_range ..) hH
  refine ⟨G, hk, ?_⟩
  filter_upwards [hf.comp_tendsto (he.continuous.tendsto x)] with y hy
  exact (hG y).trans hy

variable [NormedSpace ℝ V] [TietzeExtension.{0, 0} V]

/-- A compact coordinate model at a fixed point can be localised. -/
theorem ChartGerm.canLocalize (h : ChartGerm e f x) (he : IsOpenEmbedding e)
    (hfix : f (e x) = e x) : CanLocalize f (e x) := by
  obtain ⟨H, ⟨K, hk, hh⟩, hf⟩ := h
  have h₀ := CanLocalize.of_compact (he.injective (hf.self_of_nhds.trans hfix)) hk hh
  let d := Homeomorph.addRight x
  have hd : d 0 = x := zero_add _
  intro U hu
  have hu' : d '' ball 0 1 ∩ e ⁻¹' U ∈ 𝓝 x :=
    inter_mem ((d.isOpenMap _ isOpen_ball).mem_nhds ⟨0, mem_ball_self one_pos, hd⟩)
      (he.continuous.continuousAt.preimage_mem_nhds hu)
  obtain ⟨A, ha, hA⟩ := h₀ _ hu'
  let B := (d.trans A).trans d.symm
  have hb (v) (hv : v ∉ ball 0 1) : B v = v := by
    refine d.symm_apply_eq.mpr (ha _ fun h ↦ ?_)
    obtain ⟨z, hz, heq⟩ := h.1
    exact hv (d.injective heq ▸ hz)
  obtain ⟨G, hg, hout⟩ := extend_chart_homeomorph (he.comp d.isOpenEmbedding) B hb
  have heq (v) : G (e v) = e (A v) := by
    have ht : G (e (d (d.symm v))) = e (d (d.symm (A (d (d.symm v))))) :=
      hg (d.symm v)
    simpa only [Homeomorph.apply_symm_apply] using ht
  refine ⟨G, fun y hy ↦ ?_, ?_⟩
  · by_cases hm : y ∈ range e
    · obtain ⟨v, rfl⟩ := hm
      rw [heq, ha _ (fun h ↦ hy h.2)]
    exact hout _ fun ⟨v, _, hv⟩ ↦ hm ⟨d v, hv⟩
  rw [← he.map_nhds_eq, Filter.EventuallyEq, Filter.eventually_map]
  filter_upwards [hf, hA] with v hv hv'
  exact (heq v).trans ((congrArg e hv').trans hv)

assert_standard_axioms ChartGerm.canLocalize
assert_standard_axioms CanLocalize.chartGerm

end TopologyByExample.FixedPointIndex
