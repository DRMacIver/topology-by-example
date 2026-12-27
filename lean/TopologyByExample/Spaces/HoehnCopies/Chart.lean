/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Fan
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Charts around the fan

Each drawing is the restriction of a continuous plane map that is
injective on a neighborhood of the standard fan. It is enough that a
new fan lies in this neighborhood to compose the drawings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

/-- A continuous injection on a neighborhood of the standard fan. -/
structure Chart where
  /-- Ambient continuous map. -/
  fn : Plane → Plane
  /-- Region of injectivity. -/
  region : Set Plane
  /-- The ambient map is continuous everywhere. -/
  cont : Continuous fn
  /-- Local injectivity. -/
  inj : InjOn fn region
  /-- The region contains the fan. -/
  contains : ∀ x : T, fan x ∈ region
  /-- The region is open. -/
  isOpen : IsOpen region

namespace Chart

/-- The standard drawing. -/
def start : Chart := ⟨id, univ, continuous_id, injective_id.injOn, fun _ ↦ trivial, isOpen_univ⟩

/-- The drawing of the star inside the chart. -/
def draw (E : Chart) (x : T) := E.fn (fan x)

theorem draw_cont (E : Chart) : Continuous E.draw := E.cont.comp fan_cont

theorem draw_inj (E : Chart) : Injective E.draw :=
  fun x y h ↦ fan_inj (E.inj (E.contains x) (E.contains y) h)

/-- Refine inside the region of a chart. -/
def compose (E F : Chart) (h : ∀ x, F.draw x ∈ E.region) : Chart where
  fn := E.fn ∘ F.fn
  region := F.region ∩ F.fn ⁻¹' E.region
  cont := E.cont.comp F.cont
  inj := fun _ hx _ hy he ↦ F.inj hx.1 hy.1 (E.inj hx.2 hy.2 he)
  contains x := ⟨F.contains x, h x⟩
  isOpen := F.isOpen.inter (E.isOpen.preimage F.cont)

theorem compose_draw (E F : Chart) (h : ∀ x, F.draw x ∈ E.region) (x : T) :
    (E.compose F h).draw x = E.fn (F.draw x) := rfl

/-- A small uniform perturbation of the fan lies in the chart and
changes the drawing only slightly. -/
theorem tolerance (E : Chart) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ x : T, ∀ z : Plane, dist z (fan x) < δ →
      z ∈ E.region ∧ dist (E.fn z) (E.draw x) < ε := by
  have hk := isCompact_range fan_cont
  obtain ⟨ρ, hρ, hr⟩ := hk.exists_cthickening_subset_open E.isOpen
    (range_subset_iff.mpr E.contains)
  have hc := hk.cthickening (r := ρ)
  obtain ⟨σ, hσ, hs⟩ := Metric.uniformContinuousOn_iff.mp
    (hc.uniformContinuousOn_of_continuous E.cont.continuousOn) ε hε
  refine ⟨min ρ σ, lt_min hρ hσ, fun x z hz ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp hz
  have hm : z ∈ Metric.cthickening ρ (range fan) :=
    Metric.mem_cthickening_of_dist_le z (fan x) _ _ (mem_range_self x) h₁.le
  exact ⟨hr hm, hs _ hm _ (Metric.self_subset_cthickening _ (mem_range_self x)) h₂⟩

end Chart

end TopologyByExample.HoehnCopies
