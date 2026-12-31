/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointStripReturns
public import TopologyByExample.Theorems.FixedPointDropRemoval
import TopologyByExample.Theorems.FixedPointStripTube
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cancelling fixed points at the ends of a strip

A small perturbation protects the bottom edge and concentrates
projected returns near it. Thicken the strip and then move its top
strictly below the bottom. No new fixed points occur in the region
of motion, and every other fixed point keeps its original germ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
  {c : ℝ → ℝ} {e : Space n → X}

/-- Remove the fixed points of the bottom edge of a strip, keeping
the germs at every other fixed point. The first and transverse
coordinates can agree near the edge only on the axis. -/
theorem cancel_strip (hn : 2 ≤ n) (he : IsOpenEmbedding e) (f : X ≃ₜ X)
    (hc : Continuous c) (hnn : ∀ s ∈ Icc 0 1, 0 ≤ c s)
    (hβ : ∀ s ∈ Icc 0 1, f (e (s, 0, 0)) = e (s, c s, 0))
    (hfix : ∀ s ∈ Icc 0 1, ∀ z ∈ Icc 0 (c s), f (e (s, z, 0)) = e (s, z, 0) → z = 0)
    {U : Set (Space n)} (ho : IsOpen U) (hs : ∀ s ∈ Icc 0 1, (s, 0, 0) ∈ U)
    (hnear : ∀ s z w u, (s, z, w) ∈ U → f (e (s, z, w)) = e (s, u, w) →
      z = 0 ∧ w = 0 ∧ (s ∉ Icc 0 1 → u < 0)) :
    ∃ F ∈ Isotopy.supportedIn (range e),
      (∀ x, F.map 1 (f x) = x ↔ f x = x ∧ x ∉ range (bottom e)) ∧
      ∀ x, f x = x → x ∉ range (bottom e) → F.map 1 =ᶠ[𝓝 x] id := by
  obtain ⟨N, hN, hsub, hb⟩ := bottom_patch ho hs
  have hfix' : ∀ x ∈ stripSet n c, f (e x) = e x → x.2.1 = 0 := by
    rintro ⟨s, z, w⟩ ⟨hs', hz, hw⟩
    change w = 0 at hw
    subst w
    exact hfix s hs' z hz
  have hnear' : ∀ x ∈ stripSet n c, x ∈ N → ∀ y ∈ stripSet n c,
      x.1 = y.1 → f (e x) = e y → x.2.1 = 0 := by
    rintro ⟨s, z, w⟩ ⟨-, -, hw⟩ hx ⟨t, u, v⟩ ⟨-, -, hv⟩ h
    change w = 0 at hw
    change v = 0 at hv
    change s = t at h
    subst w v t
    exact fun heq ↦ (hnear s z 0 u (hsub hx) heq).1
  obtain ⟨H, hH, hF, hG, hkeep, hret⟩ := concentrate_returns hn he f hc hN hb hfix' hnear'
  let g := f.trans (H.map 1)
  have hg (x) (hx : x ∈ N) : g (e x) = f (e x) := hkeep x hx
  have hgβ (s) (h : s ∈ Icc (0 : ℝ) 1) : g (e (s, 0, 0)) = e (s, c s, 0) :=
    (hg _ (interior_subset (hb s h))).trans (hβ s h)
  obtain ⟨D, hd, hi, hstay⟩ := strip_tube he g hc isOpen_interior hret
  have hr (s z w u) (hx : (s, z, w) ∈ D) (hy : (s, u, w) ∈ D)
      (heq : g (e (s, z, w)) = e (s, u, w)) :
      z = 0 ∧ w = 0 ∧ (s ∉ Icc 0 1 → u < 0) := by
    have hmem := interior_subset (hstay _ hx _ hy rfl heq)
    rw [hg _ hmem] at heq
    exact hnear s z w u (hsub hmem) heq
  obtain ⟨G, hG', hfree, hid⟩ := drop_removal he g hc hnn hgβ hd hi hr
  refine ⟨H.trans G, Isotopy.trans_mem_supportedIn hH hG',
    fun x ↦ (hfree x).trans (and_congr_left' (hF x)), fun x hx hb' ↦ ?_⟩
  filter_upwards [hG x hx, hid x ((hF x).mpr hx) hb'] with y hy hy'
  exact (congrArg (G.map 1) hy).trans hy'

/-- If the height vanishes just at the two ends, the same construction
removes exactly the pair of fixed points at the ends of the strip. -/
theorem cancel_pair (hn : 2 ≤ n) (he : IsOpenEmbedding e) (f : X ≃ₜ X)
    (hc : Continuous c) (h₀ : c 0 = 0) (h₁ : c 1 = 0) (hp : ∀ s ∈ Ioo 0 1, 0 < c s)
    (hβ : ∀ s ∈ Icc 0 1, f (e (s, 0, 0)) = e (s, c s, 0))
    (hfix : ∀ s ∈ Icc 0 1, ∀ z ∈ Icc 0 (c s), f (e (s, z, 0)) = e (s, z, 0) → z = 0)
    {U : Set (Space n)} (ho : IsOpen U) (hs : ∀ s ∈ Icc 0 1, (s, 0, 0) ∈ U)
    (hnear : ∀ s z w u, (s, z, w) ∈ U → f (e (s, z, w)) = e (s, u, w) →
      z = 0 ∧ w = 0 ∧ (s ∉ Icc 0 1 → u < 0)) :
    ∃ F ∈ Isotopy.supportedIn (range e),
      (∀ x, F.map 1 (f x) = x ↔ f x = x ∧ x ≠ e (0, 0, 0) ∧ x ≠ e (1, 0, 0)) ∧
      ∀ x, f x = x → x ≠ e (0, 0, 0) → x ≠ e (1, 0, 0) → F.map 1 =ᶠ[𝓝 x] id := by
  have hnn (s : ℝ) (h : s ∈ Icc (0 : ℝ) 1) : 0 ≤ c s := by
    rcases h.1.eq_or_lt with h | hl
    · rw [← h, h₀]
    rcases h.2.eq_or_lt with h | hr
    · rw [h, h₁]
    exact (hp s ⟨hl, hr⟩).le
  obtain ⟨F, hF, hf, hg⟩ := cancel_strip hn he f hc hnn hβ hfix ho hs hnear
  have hout (x) (hx : f x = x) (hl : x ≠ e (0, 0, 0)) (hr : x ≠ e (1, 0, 0)) :
      x ∉ range (bottom e) := by
    rintro ⟨s, rfl⟩
    have hl' : 0 < (s : ℝ) := s.property.1.lt_of_ne fun h ↦
      hl (by rw [bottom, ← h])
    have hr' : (s : ℝ) < 1 := s.property.2.lt_of_ne fun h ↦
      hr (by rw [bottom, h])
    exact (hp _ ⟨hl', hr'⟩).ne (congrArg (fun p : Space n ↦ p.2.1)
      (he.injective (hx.symm.trans (hβ s s.property))))
  refine ⟨F, hF, fun x ↦ (hf x).trans ⟨fun h ↦ ?_, fun h ↦ ?_⟩,
    fun x hx hl hr ↦ hg x hx (hout _ hx hl hr)⟩
  · exact ⟨h.1, fun h' ↦ h.2 ⟨0, h'.symm⟩, fun h' ↦ h.2 ⟨1, h'.symm⟩⟩
  exact ⟨h.1, hout _ h.1 h.2.1 h.2.2⟩

assert_standard_axioms vertical_drop
assert_standard_axioms cancel_strip
assert_standard_axioms cancel_pair

end TopologyByExample.FixedPointIndex.ChartStrip
