/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Variable
public import TopologyByExample.Theorems.PlanarLipschitz.Weights
import Mathlib.Tactic.Linarith

/-!
# Unbounded products along a single forward orbit

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ} {L : ℂ → ℝ}

/-- For a fixed-point-free map some orbit has unbounded forward products
of local expansion bounds. The bounds need apply only to close pairs
whose images require a detour near both endpoints. -/
theorem unbounded_products (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : ContinuousOn f K) (hm : MapsTo f K K) (hn : ∀ x ∈ K, f x ≠ x) :
    ∃ a > 0, ∀ L : ℂ → ℝ, (∀ x ∈ K, 0 ≤ L x) →
      ∀ δ > 0, (∀ x ∈ K, ∀ y ∈ K, dist x y < δ →
        Apart K a (f x) (f y) → Apart K a (f y) (f x) →
          dist (f x) (f y) ≤ L x * dist x y) →
      ∃ x ∈ K, ∀ M, ∃ n, M < amplification f L x n := by
  obtain ⟨a, ha, R, hr, h⟩ := variable_expansion hk hc ho hf hm hn
  refine ⟨a, ha, ?_⟩
  intro L hl δ hδ hlocal
  by_contra! hb
  obtain ⟨r, h'⟩ := orbit_weights hm hl hb (lt_min hr (half_pos hδ))
  obtain ⟨x, hx, y, hy, hd, hd', hx', hy'⟩ := h r
    (fun _ hx ↦ ⟨(h' _ hx).1, (h' _ hx).2.1.trans (min_le_left _ _)⟩)
  obtain ⟨h₁, h₂, h₃⟩ := h' _ hx
  obtain ⟨h₄, h₅, h₆⟩ := h' _ hy
  have hxy : dist x y < δ := by
    linarith [h₂.trans (min_le_right _ _), h₅.trans (min_le_right _ _)]
  let b := min (L x) (L y)
  have hxL := hlocal x hx y hy hxy hx' hy'
  have hyL := hlocal y hy x hx (by rwa [dist_comm]) hy' hx'
  rw [dist_comm (f y), dist_comm y] at hyL
  have hpos : 0 < dist (f x) (f y) := (add_pos (h' _ (hm hx)).1 (h' _ (hm hy)).1).trans_le hd'
  have hb' : dist (f x) (f y) ≤ b * dist x y := by
    rcases le_total (L x) (L y) with hh | hh
    · rwa [show b = L x from min_eq_left hh]
    rwa [show b = L y from min_eq_right hh]
  have hbp : 0 < b := pos_of_mul_pos_left (hpos.trans_le hb') dist_nonneg
  refine (hd'.trans hb').not_gt ?_
  exact lt_of_lt_of_le (mul_lt_mul_of_pos_left hd hbp)
    (by
      rw [mul_add]
      exact add_le_add
        ((mul_le_mul_of_nonneg_right (min_le_left _ _) h₁.le).trans h₃)
        ((mul_le_mul_of_nonneg_right (min_le_right _ _) h₄.le).trans h₆))

/-- Bounded forward products suffice for a fixed point. The bound may
depend on the orbit and individual factors may exceed one. -/
theorem fixed_of_bounded_products (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hm : MapsTo f K K)
    (hl : ∀ x ∈ K, 0 ≤ L x) {δ : ℝ} (hδ : 0 < δ)
    (h : ∀ x ∈ K, ∀ y ∈ K, dist x y < δ → dist (f x) (f y) ≤ L x * dist x y)
    (hb : ∀ x ∈ K, ∃ M, ∀ n, amplification f L x n ≤ M) :
    ∃ x ∈ K, f x = x := by
  have hf : ContinuousOn f K := by
    intro x hx
    refine Metric.continuousWithinAt_iff.mpr fun ε he ↦ ?_
    have hp : 0 < L x + 1 := by linarith [hl x hx]
    refine ⟨min δ (ε / (L x + 1)), lt_min hδ (div_pos he hp), ?_⟩
    intro y hy hd
    rw [dist_comm] at hd ⊢
    have hh := lt_min_iff.mp hd
    linarith [h _ hx _ hy hh.1, (lt_div_iff₀ hp).mp hh.2, dist_nonneg (x := x) (y := y)]
  by_contra! hn
  obtain ⟨_, _, hu⟩ := unbounded_products hk hc ho hf hm hn
  obtain ⟨x, hx, hlarge⟩ := hu _ hl δ hδ fun _ hx _ hy hd _ _ ↦ h _ hx _ hy hd
  obtain ⟨M, hM⟩ := hb x hx
  obtain ⟨n, hn'⟩ := hlarge M
  exact hn'.not_ge (hM n)

end TopologyByExample.PlanarLipschitz
