/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShortDistanceExpansion
public import Mathlib.Topology.Instances.Real.Lemmas
import TopologyByExample.Theorems.InitialSegments
import TopologyByExample.Theorems.IntervalOscillation
import TopologyByExample.Theorems.ShrinkingLifts
import Mathlib.Tactic.FieldSimp
import Mathlib.Topology.MetricSpace.Pseudo.Constructions
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Uniform landing under a dilation

Lifting the curves on one interval controls the oscillation on
each of its successive rescalings. To control the whole tail
we use two adjacent intervals and the gap at a fixed distance.
The argument also applies to maps with a neutral fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [PseudoMetricSpace Y] {G : Y → Y} {K : Set Y}
  {F : ℝ → X → Y} {S : Set X} {p : X → X} {d R r : ℝ}

namespace ExpandsShortDistances

/-- Every successive time interval has small image, uniformly in the labels. -/
theorem eventually_dist_lt_on_rescaled_intervals (h : ExpandsShortDistances G K r)
    (hr : 0 < r) (hk : IsCompact K) (hg : Continuous G) (hp : MapsTo p S S)
    (hd : 1 < d) (hR : 0 < R)
    (hc : ∀ x ∈ S, ContinuousOn (fun t ↦ F t x) (Ioc 0 R))
    (hm : ∀ t ∈ Ioc 0 R, ∀ x ∈ S, F t x ∈ K)
    (he : ∀ t ∈ Ioc 0 R, ∀ x ∈ S, G (F t x) = F (d * t) (p x))
    {a : ℝ} (ha : 0 < a) (hi : ∀ s ∈ Icc (R / d) R, ∀ t ∈ Icc s R, t - s ≤ a →
      ∀ x ∈ S, dist (F s x) (F t x) ≤ r)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ∀ x ∈ S, ∀ t ∈ Icc (R / d ^ n / d) (R / d ^ n),
      dist (F (R / d ^ n) x) (F t x) < ε := by
  have hd₀ := zero_lt_one.trans hd
  let f (n : ℕ) (s : ℝ) := F (s / d ^ n)
  have ht (n : ℕ) (s) (hs : s ∈ Icc (R / d) R) : s / d ^ n ∈ Ioc 0 R := by
    have h₀ := (div_pos hR hd₀).trans_le hs.1
    exact ⟨div_pos h₀ (pow_pos hd₀ _), (div_le_self h₀.le (one_le_pow₀ hd.le)).trans hs.2⟩
  have hc' (n : ℕ) (x) (hx : x ∈ S) : ContinuousOn (fun t ↦ f n t x) (Icc (R / d) R) :=
    (hc x hx).comp (f := fun t ↦ t / d ^ n) (continuous_id.div_const _).continuousOn
      fun t h ↦ ht n t h
  have hm' (n : ℕ) (s) (hs : s ∈ Icc (R / d) R) (x) (hx : x ∈ S) : f n s x ∈ K :=
    hm _ (ht n s hs) x hx
  have he' (n : ℕ) (s) (hs : s ∈ Icc (R / d) R) (x) (hx : x ∈ S) :
      G (f (n + 1) s x) = f n s (p x) := by
    unfold f
    rw [he _ (ht (n + 1) s hs) x hx, pow_succ]
    congr 1
    field_simp
  have hh := h.eventually_dist_end_lt_of_lifts hr hk hg hp f hc' hm' he' ha
    (by simpa only [f, pow_zero, div_one] using hi) hε
  filter_upwards [hh] with n hn x hx t ht'
  have ht₁ : R / d ≤ t * d ^ n := by
    rw [← div_le_iff₀ (pow_pos hd₀ n), div_div, mul_comm d, ← div_div]
    exact ht'.1
  have h₀ := hn x hx (t * d ^ n) ⟨ht₁, (le_div_iff₀ (pow_pos hd₀ n)).mp ht'.2⟩
  simpa only [f, mul_div_cancel_right₀ _ (pow_pos hd₀ n).ne'] using h₀

/-- Suppose the action on a family of curves multiplies the parameter
by a constant greater than one, possibly changing the label. If short
distances strictly increase on a compact set containing all the curves
and they have a common modulus on the first interval, then the curves
land uniformly. No estimate of the rate of expansion is required. -/
theorem exists_tendstoUniformlyOn [CompleteSpace Y] (h : ExpandsShortDistances G K r)
    (hr : 0 < r) (hk : IsCompact K) (hg : Continuous G) (hp : MapsTo p S S)
    (hd : 1 < d) (hR : 0 < R)
    (hc : ∀ x ∈ S, ContinuousOn (fun t ↦ F t x) (Ioc 0 R))
    (hm : ∀ t ∈ Ioc 0 R, ∀ x ∈ S, F t x ∈ K)
    (he : ∀ t ∈ Ioc 0 R, ∀ x ∈ S, G (F t x) = F (d * t) (p x))
    {a : ℝ} (ha : 0 < a) (hi : ∀ s ∈ Icc (R / d) R, ∀ t ∈ Icc s R, t - s ≤ a →
      ∀ x ∈ S, dist (F s x) (F t x) ≤ r) :
    ∃ g : X → Y, TendstoUniformlyOn F g (𝓝[>] 0) S := by
  refine exists_tendstoUniformlyOn_of_small_initial_segments F fun ε hε ↦ ?_
  have hη := lt_min hε hr
  obtain ⟨δ, hδ, hgap⟩ := h.exists_gap hk hg hη
  obtain ⟨n, hn⟩ := eventually_atTop.1
    (h.eventually_dist_lt_on_rescaled_intervals hr hk hg hp hd hR hc hm he ha hi (lt_min hη hδ))
  have hd₀ := zero_lt_one.trans hd
  let s := R / d ^ (n + 1)
  have hs : 0 < s := div_pos hR (pow_pos hd₀ _)
  have hsub : Ioc 0 s ⊆ Ioc 0 R := Ioc_subset_Ioc_right
    (div_le_self hR.le (one_le_pow₀ hd.le))
  have h₁ (x) (hx : x ∈ S) (t) (ht : t ∈ Icc (s / d) s) :
      dist (F s x) (F t x) < min ε r :=
    (hn (n + 1) (Nat.le_succ _) x hx t ht).trans_le (min_le_left _ _)
  have h₂ (x) (hx : x ∈ S) : dist (F (d * s) x) (F s x) < δ := by
    have hs' : s = R / d ^ n / d := by rw [div_div, ← pow_succ]
    have hds : d * s = R / d ^ n := by rw [hs', mul_div_cancel₀ _ hd₀.ne']
    rw [hds, hs']
    exact (hn n le_rfl x hx _ ⟨le_rfl, div_le_self (div_pos hR (pow_pos hd₀ _)).le hd.le⟩).trans_le
      (min_le_right _ _)
  have h' := dist_lt_on_initial_segment_of_gap hd hs hη hp
    (fun x hx ↦ (hc x hx).mono hsub)
    (fun t ht ↦ hm t (hsub ht)) (fun t ht ↦ he t (hsub ht))
    (fun u hu v hv huv ↦ by
      have h₀ := hgap u hu v hv (by rw [huv]; exact ⟨le_rfl, min_le_right _ _⟩)
      rwa [huv] at h₀)
    h₁ h₂
  exact ⟨s, hs, fun x hx t ht ↦ (h' x hx t ht).le.trans (min_le_left _ _)⟩

/-- With compact label space, joint continuity supplies the required
common modulus on the first time interval. -/
theorem exists_tendstoUniformlyOn_of_compact [PseudoMetricSpace X] [CompleteSpace Y]
    (h : ExpandsShortDistances G K r) (hr : 0 < r) (hk : IsCompact K)
    (hg : Continuous G) (hs : IsCompact S) (hp : MapsTo p S S)
    (hd : 1 < d) (hR : 0 < R)
    (hc : ContinuousOn (fun y : ℝ × X ↦ F y.1 y.2) (Ioc 0 R ×ˢ S))
    (hm : ∀ t ∈ Ioc 0 R, ∀ x ∈ S, F t x ∈ K)
    (he : ∀ t ∈ Ioc 0 R, ∀ x ∈ S, G (F t x) = F (d * t) (p x)) :
    ∃ g : X → Y, TendstoUniformlyOn F g (𝓝[>] 0) S := by
  have hr' : 0 < R / d := div_pos hR (zero_lt_one.trans hd)
  have hsub : Icc (R / d) R ×ˢ S ⊆ Ioc 0 R ×ˢ S :=
    fun _ hy ↦ ⟨⟨hr'.trans_le hy.1.1, hy.1.2⟩, hy.2⟩
  obtain ⟨a, ha, hmod⟩ := Metric.uniformContinuousOn_iff.mp
    ((isCompact_Icc.prod hs).uniformContinuousOn_of_continuous (hc.mono hsub)) r hr
  refine h.exists_tendstoUniformlyOn hr hk hg hp hd hR ?_ hm he (half_pos ha) ?_
  · intro x hx
    exact hc.comp (f := fun t ↦ (t, x)) (continuous_id.prodMk continuous_const).continuousOn
      fun _ ht ↦ ⟨ht, hx⟩
  intro u hu v hv huv x hx
  refine (hmod (u, x) ⟨hu, hx⟩ (v, x) ⟨⟨hu.1.trans hv.1, hv.2⟩, hx⟩ ?_).le
  rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, dist_comm, Real.dist_eq,
    abs_of_nonneg (sub_nonneg.mpr hv.1)]
  exact huv.trans_lt (half_lt_self ha)

end ExpandsShortDistances

end TopologyByExample
