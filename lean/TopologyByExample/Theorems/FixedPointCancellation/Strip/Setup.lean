/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Tent
public import TopologyByExample.Theorems.FixedPointStripHeight

/-!
# A strip with normalized endpoint neighbourhoods

The horizontal part of the formula is fixed. Only two properties of
the rest are needed, namely the height above the horizontal plane and
a contraction estimate on the transverse coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : Space n → X} {f g : X ≃ₜ X} {F : Set (Space n)}

/-- Pointwise endpoint formula and transverse estimate. -/
def EdgeLaw (f : X ≃ₜ X) (e : Space n → X) (p : Space n) : Prop :=
  ∃ (z : ℝ) (w : Fin n → ℝ),
    f (e p) = e (p.1 + p.2.1 / 4, z, w) ∧
    (p.2.1 = 0 → z = tent p.1) ∧ ‖w‖ ≤ ‖p.2.2‖ / 2

/-- A cancellation strip whose two endpoint germs are normalized. -/
structure Ready (f : X ≃ₜ X) (e : Space n → X) (F : Set (Space n)) : Prop where
  /-- Common chart. -/
  chart : IsOpenEmbedding e
  /-- Finiteness of the other fixed points in the chart. -/
  finite : F.Finite
  /-- Exact fixed locus in coordinates. -/
  fixed : ∀ p, f (e p) = e p ↔ p ∈ F ∨ p = (0, 0, 0) ∨ p = (1, 0, 0)
  /-- No other fixed point lies on the strip. -/
  free : ∀ s ∈ Icc (0 : ℝ) 1, ∀ z ∈ Icc 0 (tent s), (s, z, 0) ∉ F
  /-- The lower edge is mapped into the common chart. -/
  mapped : ∀ s ∈ Icc (0 : ℝ) 1, f (e (s, 0, 0)) ∈ range e
  /-- The endpoint formulas hold on full neighbourhoods. -/
  laws : ∀ s : ℝ, s = 0 ∨ s = 1 → ∀ᶠ p in 𝓝 (s, 0, 0), EdgeLaw f e p

theorem EdgeLaw.bottom {s : ℝ} (h : EdgeLaw f e (s, 0, 0)) :
    f (e (s, 0, 0)) = e (s, tent s, 0) := by
  obtain ⟨z, w, hf, hz, hw⟩ := h
  change ‖w‖ ≤ ‖(0 : Fin n → ℝ)‖ / 2 at hw
  simp only [norm_zero, zero_div, norm_le_zero_iff] at hw
  simpa only [hz rfl, hw, zero_div, add_zero] using hf

theorem Ready.near (h : Ready f e F) {s : ℝ} (hs : s = 0 ∨ s = 1) :
    ∀ᶠ t in 𝓝 s, f (e (t, 0, 0)) = e (t, tent t, 0) := by
  have hc : Continuous fun t : ℝ ↦ ((t, 0, 0) : Space n) := by fun_prop
  exact ((hc.tendsto s).eventually (h.laws s hs)).mono fun _ hu ↦ EdgeLaw.bottom hu

theorem Ready.endpoint (h : Ready f e F) {s : ℝ} (hs : s = 0 ∨ s = 1) :
    f (e (s, 0, 0)) = e (s, 0, 0) := by
  rw [((h.near hs).self_of_nhds)]
  rcases hs with rfl | rfl <;> simp

theorem tent_nonneg {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) : 0 ≤ tent s :=
  le_min (div_nonneg hs.1 (by norm_num)) (div_nonneg (sub_nonneg.mpr hs.2) (by norm_num))

theorem Ready.free_bottom (h : Ready f e F) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    (s, 0, 0) ∉ F :=
  h.free s hs 0 ⟨le_rfl, tent_nonneg hs⟩

theorem Ready.strip (h : Ready f e F) {s z : ℝ} (hs : s ∈ Icc (0 : ℝ) 1)
    (hz : z ∈ Icc 0 (tent s)) (he : f (e (s, z, 0)) = e (s, z, 0)) : z = 0 := by
  rcases ((h.fixed _).mp he).resolve_left (h.free s hs z hz) with h₀ | h₁
  · exact congrArg (fun p : Space n ↦ p.2.1) h₀
  · exact congrArg (fun p : Space n ↦ p.2.1) h₁

theorem Ready.change (h : Ready f e F)
    (hf : ∀ x, g x = x ↔ f x = x)
    (hm : ∀ s ∈ Icc (0 : ℝ) 1, g (e (s, 0, 0)) ∈ range e)
    (hg : ∀ s : ℝ, s = 0 ∨ s = 1 → g =ᶠ[𝓝 (e (s, 0, 0))] f) : Ready g e F where
  chart := h.chart
  finite := h.finite
  fixed p := (hf _).trans (h.fixed p)
  free := h.free
  mapped := hm
  laws s hs := by
    filter_upwards [h.laws s hs, (h.chart.continuous.tendsto _).eventually (hg s hs)]
      with p hp he
    obtain ⟨z, w, he', hz, hw⟩ := hp
    exact ⟨z, w, he.trans he', hz, hw⟩

end TopologyByExample.FixedPointIndex.Cancellation
