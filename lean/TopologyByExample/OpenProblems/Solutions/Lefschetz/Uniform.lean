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

/-- If the operators have finite output support and vanish in high degrees, one subdivision
depth puts every simplex in every output chain inside a ball of the prescribed radius. -/
theorem uniform_small {X : Type*} [MetricSpace X] [CompactSpace X] {δ : ℝ} (hd : 0 < δ)
    (L : ∀ n, Ch X n →ₗ[ℚ] Ch X (n + 1)) (hfin : ∀ n, FiniteOutput (L n))
    (ht : ∃ D, ∀ n ≥ D, L n = 0) :
    ∃ k : ℕ, ∀ n c, ∀ t ∈ (((sdSingular ℚ X (n + 1)) ^ k) (L n c)).support,
      ∃ x, Set.range t ⊆ Metric.ball x δ := by
  classical
  obtain ⟨D, hD⟩ := ht
  choose support hsupport using hfin
  have hsmall : ∀ᶠ k : ℕ in atTop, ∀ n ∈ Finset.range D, ∀ s ∈ support n,
      ∀ t ∈ (((sdSingular ℚ X (n + 1)) ^ k) (vec s)).support,
        ∃ x, Set.range t ⊆ Metric.ball x δ :=
    ((Finset.range D).finite_toSet.eventually_all).mpr fun n _ =>
      ((support n).finite_toSet.eventually_all).mpr fun s _ => eventually_small hd s
  obtain ⟨k, hk⟩ := hsmall.exists
  refine ⟨k, fun n c t ht => ?_⟩
  by_cases hn : n < D
  · obtain ⟨s, hs, hst⟩ := mem_image_support ((sdSingular ℚ X (n + 1)) ^ k) ht
    exact hk n (Finset.mem_range.mpr hn) s (hsupport n c hs) t hst
  · simp [hD n (Nat.le_of_not_gt hn)] at ht

end TopologyByExample.Lefschetz
