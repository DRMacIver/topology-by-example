/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DilationPreimages
import TopologyByExample.Theorems.IntervalOscillation
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Uniform landing from shrinking connected inverse images

Choose a single iterate for which the pullback of any small ball has
components less than half the desired size. Once a fundamental segment
for that iterate is sufficiently short, the preceding segments fit
within the required tolerance by induction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [PseudoMetricSpace Y] {G : Y → Y} {K : Set Y}
  {F : ℝ → X → Y} {p : X → X} {S : Set X} {d s r R : ℝ}

/-- A small fundamental interval and one map shrinking suitable
connected inverse images suffice to bound the full tail. -/
theorem dist_lt_on_initial_segment_of_shrinking
    (hd : 1 < d) (hs : 0 < s) (hp : MapsTo p S S)
    (hc : ∀ x ∈ S, ContinuousOn (fun t ↦ F t x) (Ioi 0))
    (hm : ∀ x ∈ S, F s x ∈ K)
    (he : ∀ t > 0, ∀ x ∈ S, G (F t x) = F (d * t) (p x))
    {ε : ℝ} (hε : 0 < ε) (hr : ε ≤ r)
    (h : ∀ z ∈ K, ∀ A : Set Y, IsPreconnected A → MapsTo G A (ball z r) →
      ∀ x ∈ A, ∀ y ∈ A, dist x y < ε / 2)
    (hi : ∀ x ∈ S, ∀ t ∈ Icc (s / d) s, dist (F s x) (F t x) < ε / 2) :
    ∀ x ∈ S, ∀ t ∈ Ioc 0 s, dist (F s x) (F t x) < ε := by
  have hd₀ := zero_lt_one.trans hd
  have hs' := div_le_self hs.le hd.le
  have hb (n : ℕ) (x) (hx : x ∈ S) (t) (ht : t ∈ Icc (s / d ^ n) s) :
      dist (F s x) (F t x) < ε := by
    induction n generalizing x t with
    | zero =>
      have ht' : t = s := le_antisymm ht.2 (by simpa using ht.1)
      simpa [ht'] using hε
    | succ n ih =>
      by_cases htt : s / d ≤ t
      · exact (hi x hx t ⟨htt, ht.2⟩).trans (half_lt_self hε)
      have htt' := le_of_not_ge htt
      have ht₀ := (div_pos hs (pow_pos hd₀ (n + 1))).trans_le ht.1
      let A := (fun u ↦ F u x) '' Icc t (s / d)
      have hA : IsPreconnected A := isPreconnected_Icc.image _
        ((hc x hx).mono fun _ hu ↦ ht₀.trans_le hu.1)
      have hmap : MapsTo G A (ball (F s (p x)) r) := by
        rintro _ ⟨u, hu, rfl⟩
        have hu₁ : s / d ^ n ≤ d * u := by
          have h' := ht.1.trans hu.1
          rw [pow_succ, ← div_div, div_le_iff₀ hd₀, mul_comm] at h'
          exact h'
        have hu₂ : d * u ≤ s := by rw [mul_comm]; exact (le_div_iff₀ hd₀).mp hu.2
        rw [mem_ball, dist_comm, he _ (ht₀.trans_le hu.1) x hx]
        exact (ih _ (hp hx) _ ⟨hu₁, hu₂⟩).trans_le hr
      have h₂ := h _ (hm _ (hp hx)) A hA hmap _ (mem_image_of_mem _ (right_mem_Icc.mpr htt'))
        _ (mem_image_of_mem _ (left_mem_Icc.mpr htt'))
      exact (dist_triangle _ (F (s / d) x) _).trans_lt
        ((add_lt_add (hi x hx _ ⟨le_rfl, hs'⟩) h₂).trans_eq (add_halves ε))
  intro x hx t ht
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (s / t) hd
  refine hb n x hx t ⟨?_, ht.2⟩
  rw [div_le_iff₀ (pow_pos hd₀ n), mul_comm]
  exact ((div_lt_iff₀ ht.1).mp hn).le

/-- Uniform landing on a compact set of labels, assuming shrinking of
connected inverse images on one layer of the curves. -/
theorem ShrinkingPreimagesOn.exists_tendstoUniformlyOn [PseudoMetricSpace X] [CompleteSpace Y]
    (h : ShrinkingPreimagesOn G K r) (hr : 0 < r)
    (hs : IsCompact S) (hp : MapsTo p S S) (hd : 1 < d) (hR : 0 < R)
    (hc : ContinuousOn (fun z : ℝ × X ↦ F z.1 z.2) (Ioi 0 ×ˢ S))
    (hm : ∀ t ∈ Ioc 0 R, ∀ x ∈ S, F t x ∈ K)
    (he : ∀ t > 0, ∀ x ∈ S, G (F t x) = F (d * t) (p x)) :
    ∃ g : X → Y, TendstoUniformlyOn F g (𝓝[>] 0) S := by
  refine exists_tendstoUniformlyOn_of_small_initial_segments F fun ε hε ↦ ?_
  have hη := lt_min hε hr
  obtain ⟨N, hN, hsh⟩ := ((eventually_gt_atTop (0 : ℕ)).and (h _ (half_pos hη))).exists
  have hd₀ := zero_lt_one.trans hd
  have hdN := pow_lt_pow_right₀ hd hN
  rw [pow_zero] at hdN
  have ha := div_pos hR (pow_pos hd₀ N)
  obtain ⟨n, hn⟩ := (h.eventually_dist_rescaled hr hs hp hd₀ ha hc
    (fun _ ht ↦ hm _ ⟨ha.trans_le ht.1, ht.2⟩) he (half_pos hη)).exists
  let s := R / d ^ n
  have hs₀ : 0 < s := div_pos hR (pow_pos hd₀ n)
  have hi (x) (hx : x ∈ S) (t) (ht : t ∈ Icc (s / d ^ N) s) :
      dist (F s x) (F t x) < min ε r / 2 := by
    have h₁ : R / d ^ N ≤ t * d ^ n := by
      rw [← div_le_iff₀ (pow_pos hd₀ n), div_div, mul_comm, ← div_div]
      exact ht.1
    have h₂ : t * d ^ n ≤ R := (le_div_iff₀ (pow_pos hd₀ n)).mp ht.2
    simpa only [s, mul_div_cancel_right₀ _ (pow_pos hd₀ n).ne'] using hn x hx _ ⟨h₁, h₂⟩
  have h' := dist_lt_on_initial_segment_of_shrinking hdN hs₀ (hp.iterate N)
    (fun x hx ↦ hc.comp (f := fun t ↦ (t, x)) (continuous_id.prodMk continuous_const).continuousOn
      fun _ ht ↦ ⟨ht, hx⟩)
    (hm _ ⟨hs₀, div_le_self hR.le (one_le_pow₀ hd.le)⟩)
    (fun _ ht _ hx ↦ iterate_dilation hp hd₀ he N ht hx) hη (min_le_right _ _) hsh hi
  exact ⟨s, hs₀, fun _ hx _ ht ↦ (h' _ hx _ ht).le.trans (min_le_left _ _)⟩

end TopologyByExample
