/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Axis
public import TopologyByExample.Theorems.TorusTrick.Parametric.Correction
import TopologyByExample.Theorems.TorusTrick.Parametric.Local
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A localized correction at a radial sink

Transport the localized correction for a sink into the chosen
axis coordinates. Agreement on a uniform neighbourhood passes to
the inverse by compactness of the time parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

variable {X : Type} [MetricSpace X] {x : X} {O : Set X} {G D : Isotopy X} {f : X ≃ₜ X}
  {e : Space → X} {p : Space}

/-- The same maps near a marked point throughout the time interval.
The neighbourhood is independent of time. -/
def Agree (D G : Isotopy X) (x : X) : Prop :=
  ∀ᶠ y in 𝓝 x, ∀ t, D.map t y = G.map t y

theorem Agree.inverse (h : Agree D G x) (hx : ∀ t, G.map t x = x) :
    Agree D.inverse G.inverse x := by
  have hi (t) : G.inverse.map t x = x := (G.map t).symm_apply_eq.mpr (hx t).symm
  filter_upwards [G.inverse.uniform_nhds hi h] with y hy
  intro t
  apply (D.map t).symm_apply_eq.mpr
  exact ((hy t t).trans ((G.map t).apply_symm_apply y)).symm

/-- A correction is supported near the marked point and has the desired
germ throughout, with no effect on the fixed set at the final time. -/
structure Correction (f : X ≃ₜ X) (G D : Isotopy X) (x : X) (O : Set X) : Prop where
  /-- Allowed support region. -/
  support : D ∈ Isotopy.supportedIn O
  /-- Coincidence on a uniform neighbourhood. -/
  agrees : Agree D G x
  /-- Exact preservation of fixed points. -/
  fixed : ∀ z, D.map 1 (f z) = z ↔ f z = z

theorem Correction.last (h : Correction f G D x O) (hl : G.map 1 =ᶠ[𝓝 x] id) :
    D.map 1 =ᶠ[𝓝 x] id := by
  filter_upwards [h.agrees, hl] with z hz hz'
  exact (hz 1).trans hz'

/-- Localize at a sink in arbitrary axis coordinates. -/
theorem at_sink (he : IsOpenEmbedding e) (ho : O ∈ 𝓝 (e p))
    (hx : ∀ t, G.map t (e p) = e p) (hl : G.map 1 =ᶠ[𝓝 (e p)] id)
    (hf : ∀ᶠ z in 𝓝 p, f (e z) = e (p + (1 / 2 : ℝ) • (z - p))) :
    ∃ D, Correction f G D (e p) O := by
  let L : TorusTrick.E ≃L[ℝ] Space :=
    ContinuousLinearEquiv.ofFinrankEq (by simp [TorusTrick.E, Space, Module.finrank_prod])
  let c := L.toHomeomorph.trans (Homeomorph.addLeft p)
  let b := e ∘ c
  have hc (z) : c z = p + L z := rfl
  have hc₀ : c 0 = p := by rw [hc, map_zero, add_zero]
  have hb : IsOpenEmbedding b := he.comp c.isOpenEmbedding
  have hb₀ : b 0 = e p := congrArg e hc₀
  have ht : Tendsto c (𝓝 0) (𝓝 p) := hc₀ ▸ c.continuous.tendsto 0
  have hu : Tendsto b (𝓝 0) (𝓝 (e p)) := hb₀ ▸ hb.continuous.tendsto 0
  obtain ⟨r, hr, hs⟩ := nhds_basis_closedBall.mem_iff.mp
    ((ht.eventually hf).and (hu.eventually (eventually_mem_set.mpr ho)))
  have h (z) (hz : ‖z‖ ≤ r) : f (b z) = b ((1 / 2 : ℝ) • z) := by
    refine (hs (mem_closedBall_zero_iff.mpr hz)).1.trans ?_
    unfold b
    rw [comp_apply, hc, hc, add_sub_cancel_left, map_smul]
  obtain ⟨D, hd, ⟨W, hw, hp, hg⟩, hf'⟩ := TorusTrick.sink_correction hb G
    (fun t ↦ by rw [hb₀, hx]) (by rwa [hb₀]) f hr h
  rw [hb₀] at hp
  refine ⟨D, fun t z hn ↦ hd t z ?_, ?_, hf'⟩
  · rintro ⟨v, hv, rfl⟩
    exact hn (hs (ball_subset_closedBall hv)).2
  filter_upwards [hw.mem_nhds hp] with y hy
  exact fun t ↦ hg t y hy

end TopologyByExample.FixedPointIndex.Cancellation.Three
