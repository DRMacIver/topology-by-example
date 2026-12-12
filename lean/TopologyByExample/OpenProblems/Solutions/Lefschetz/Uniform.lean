/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Subdivision
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Support

/-!
# A common subdivision depth for finitely supported operators

A family of chain operators with finite output support in finitely many degrees admits
one subdivision depth at which all its output simplices have small images.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter

namespace TopologyByExample.Lefschetz

/-- Subdivide chains carried by a prescribed finite set of simplices uniformly. -/
theorem eventually_small_on {X : Type*} [MetricSpace X] [CompactSpace X] {δ : ℝ}
    (hd : 0 < δ) {n : ℕ} (t : Finset (Simplex X n)) :
    ∀ᶠ k : ℕ in atTop, ∀ c : Ch X n, c.support ⊆ t →
      ∀ u ∈ (((sdSingular ℚ X n) ^ k) c).support, ∃ x, Set.range u ⊆ Metric.ball x δ := by
  have h : ∀ᶠ k : ℕ in atTop, ∀ s ∈ t, ∀ u ∈ (((sdSingular ℚ X n) ^ k) (vec s)).support,
      ∃ x, Set.range u ⊆ Metric.ball x δ :=
    t.finite_toSet.eventually_all.mpr fun s _ ↦ eventually_small hd s
  filter_upwards [h] with k hk c hc u hu
  obtain ⟨s, hs, hsu⟩ := mem_image_support ((sdSingular ℚ X n) ^ k) hu
  exact hk s (hc hs) u hsu

/-- If the operators have finite output support and vanish in high degrees, sufficiently many
subdivisions put every simplex in every output chain inside a ball of the prescribed radius. -/
theorem uniform_small {X : Type*} [MetricSpace X] [CompactSpace X] {δ : ℝ} (hd : 0 < δ)
    (L : ∀ n, Ch X n →ₗ[ℚ] Ch X (n + 1)) (hfin : ∀ n, FiniteOutput (L n))
    (ht : ∃ D, ∀ n ≥ D, L n = 0) :
    ∀ᶠ k : ℕ in atTop, ∀ n c, ∀ t ∈ (((sdSingular ℚ X (n + 1)) ^ k) (L n c)).support,
      ∃ x, Set.range t ⊆ Metric.ball x δ := by
  classical
  obtain ⟨D, hD⟩ := ht
  choose support hsupport using hfin
  have hsmall := (Finset.range D).finite_toSet.eventually_all.mpr
    (fun n _ ↦ eventually_small_on hd (support n))
  filter_upwards [hsmall] with k hk n c t ht
  by_cases hn : n < D
  · exact hk n (Finset.mem_range.mpr hn) (L n c) (hsupport n c) t ht
  · simp [hD n (Nat.le_of_not_gt hn)] at ht

end TopologyByExample.Lefschetz
