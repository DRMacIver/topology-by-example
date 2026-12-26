/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShortDistanceExpansion
import TopologyByExample.Theorems.IntervalOscillation
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Uniform shrinking of iterated lifts of short paths

Consider a family of paths followed by successive lifts under a
continuous map on a metric space. On a compact set where the map
strictly increases short distances, lifts of uniformly short paths
shrink uniformly. No common expansion factor is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter

namespace TopologyByExample

variable {X Y : Type*} [PseudoMetricSpace Y] {G : Y → Y} {K : Set Y}
  {a b r : ℝ} {S : Set X} {p : X → X}

/-- If the initial arcs are short enough, the distance of their endpoints
to one another tends uniformly to zero under iterated lifting. The
index map allows a lift to have a different label from its image. -/
theorem ExpandsShortDistances.eventually_dist_lt_of_lifts
    (h : ExpandsShortDistances G K r) (hr : 0 < r) (hk : IsCompact K)
    (hg : Continuous G) (hp : MapsTo p S S) (F : ℕ → ℝ → X → Y)
    (hc : ∀ n, ∀ x ∈ S, ContinuousOn (fun t ↦ F n t x) (Icc a b))
    (hm : ∀ n, ∀ t ∈ Icc a b, ∀ x ∈ S, F n t x ∈ K)
    (he : ∀ n, ∀ t ∈ Icc a b, ∀ x ∈ S, G (F (n + 1) t x) = F n t (p x))
    {d : ℝ} (hi : ∀ s ∈ Icc a b, ∀ t ∈ Icc s b, t - s ≤ d →
      ∀ x ∈ S, dist (F 0 s x) (F 0 t x) ≤ r)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in atTop, ∀ s ∈ Icc a b, ∀ t ∈ Icc s b, t - s ≤ d →
      ∀ x ∈ S, dist (F n s x) (F n t x) < ε := by
  have hu (n : ℕ) (s) (hs : s ∈ Icc a b) (t) (ht : t ∈ Icc s b) (hd : t - s ≤ d)
      (x) (hx : x ∈ S) : dist (F n s x) (F n t x) ≤ r := by
    induction n generalizing t x with
    | zero => exact hi s hs t ht hd x hx
    | succ n ih =>
      have hsub : Icc s t ⊆ Icc a b := Icc_subset_Icc hs.1 ht.2
      have hv := isPreconnected_Icc.image _ ((hc (n + 1) x hx).mono hsub)
      refine (h.dist_lt_of_isPreconnected hr hv ?_
        (mem_image_of_mem _ (left_mem_Icc.mpr ht.1))
        (mem_image_of_mem _ (right_mem_Icc.mpr ht.1)) ?_).le
      · rintro _ ⟨u, hu, rfl⟩
        exact hm _ u (hsub hu) x hx
      · rintro _ ⟨u, hu, rfl⟩
        dsimp only
        rw [he _ s hs _ hx, he _ u (hsub hu) _ hx]
        exact ih u ⟨hu.1, hu.2.trans ht.2⟩ (by linarith [hu.2])
          (p x) (hp hx)
  obtain ⟨δ, hδ, hgap⟩ := h.exists_gap hk hg hε
  obtain ⟨N, hN⟩ := exists_nat_gt (r / δ)
  filter_upwards [eventually_ge_atTop N] with n hn s hs t ht hd x hx
  by_contra! hlarge
  have ht' : t ∈ Icc a b := ⟨hs.1.trans ht.1, ht.2⟩
  have hb (m : ℕ) (y) (hy : y ∈ S) (hl : ε ≤ dist (F m s y) (F m t y)) :
      dist (F m s y) (F m t y) + m * δ ≤ r := by
    induction m generalizing y with
    | zero => simpa using hu 0 s hs t ht hd y hy
    | succ m ih =>
      have h1 := hgap _ (hm (m + 1) s hs y hy) _ (hm (m + 1) t ht' y hy)
        ⟨hl, hu _ s hs t ht hd y hy⟩
      rw [he _ s hs _ hy, he _ t ht' _ hy] at h1
      have h2 := ih (p y) (hp hy) (by linarith)
      push_cast
      linarith
  have hm := hb n x hx hlarge
  have hl : r / δ < n := hN.trans_le (Nat.cast_le.mpr hn)
  linarith [(div_lt_iff₀ hδ).mp hl]

/-- A uniform modulus at a single scale for paths on a compact interval
suffices for uniform shrinking of their lifts on the whole interval. -/
theorem ExpandsShortDistances.eventually_dist_end_lt_of_lifts
    (h : ExpandsShortDistances G K r) (hr : 0 < r) (hk : IsCompact K)
    (hg : Continuous G) (hp : MapsTo p S S) (F : ℕ → ℝ → X → Y)
    (hc : ∀ n, ∀ x ∈ S, ContinuousOn (fun t ↦ F n t x) (Icc a b))
    (hm : ∀ n, ∀ t ∈ Icc a b, ∀ x ∈ S, F n t x ∈ K)
    (he : ∀ n, ∀ t ∈ Icc a b, ∀ x ∈ S, G (F (n + 1) t x) = F n t (p x))
    {d : ℝ} (hd : 0 < d) (hi : ∀ s ∈ Icc a b, ∀ t ∈ Icc s b, t - s ≤ d →
      ∀ x ∈ S, dist (F 0 s x) (F 0 t x) ≤ r)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in atTop, ∀ x ∈ S, ∀ t ∈ Icc a b, dist (F n b x) (F n t x) < ε := by
  obtain ⟨N, hN⟩ := exists_nat_gt ((b - a) / d)
  let η := ε / (N + 1 : ℝ)
  have hn : 0 < (N + 1 : ℝ) := add_pos_of_nonneg_of_pos (Nat.cast_nonneg _) one_pos
  have hη : 0 < η := div_pos hε hn
  have hη' : N * η < ε := by
    have ht : η * (N + 1 : ℝ) = ε := div_mul_cancel₀ _ hn.ne'
    linarith
  filter_upwards [h.eventually_dist_lt_of_lifts hr hk hg hp F hc hm he hi hη] with n hn x hx t ht
  rw [dist_comm]
  exact lt_of_le_of_lt (dist_le_of_short_steps (fun s ↦ F n s x) hd
    (fun s hs u hu hu' ↦ (hn s hs u hu hu' x hx).le) N ht
      (by linarith [ht.1, (div_lt_iff₀ hd).mp hN])) hη'

end TopologyByExample
