/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Three.Forward.Tube
import TopologyByExample.Theorems.FixedPointCompactExtension
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A forward target isotopy for a source and a sink

Fit a closed tube inside the prescribed open neighbourhood in a
three-dimensional chart. Extend the tube isotopy by the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open DirectionalCancellation

/-- Advance the interior of a chart segment, with prescribed expanding
and contracting radial germs at the two stationary endpoints. -/
theorem forward_target {X : Type} [MetricSpace X] {e : ℝ × ℝ × ℝ → X} {O : Set X}
    (he : IsOpenEmbedding e) (ho : IsOpen O) (ha : ∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O) :
    ∃ T ∈ Isotopy.supportedIn O,
      (∀ t, T.map t (e (0, 0)) = e (0, 0)) ∧ (∀ t, T.map t (e (1, 0)) = e (1, 0)) ∧
      (∀ᶠ z in 𝓝 (0 : ℝ × ℝ × ℝ), T.map 1 (e z) = e ((2 : ℝ) • z)) ∧
      (∀ᶠ z in 𝓝 ((1, 0) : ℝ × ℝ × ℝ),
        T.map 1 (e z) = e ((1, 0) + (1 / 2 : ℝ) • (z - (1, 0)))) ∧
      ∀ s ∈ Icc (0 : ℝ) 1, ∃ u ∈ Icc (0 : ℝ) 1,
        T.map 1 (e (s, 0)) = e (u, 0) ∧ (s ∈ Ioo (0 : ℝ) 1 → s < u) := by
  obtain ⟨R, hr, hO⟩ := tube_inside (P := fun z ↦ e z ∈ O)
    (fun s hs ↦ (ho.preimage he.continuous).mem_nhds (ha s hs))
  obtain ⟨r, hr₀, hl⟩ := exists_between (lt_min hr zero_lt_one)
  obtain ⟨hrR, hr₁⟩ := lt_min_iff.mp hl
  have hu : tube (ℝ × ℝ) r ⊆ tube (ℝ × ℝ) R :=
    prod_mono (Icc_subset_Icc (neg_le_neg hrR.le) (add_le_add le_rfl hrR.le))
      (closedBall_subset_closedBall hrR.le)
  obtain ⟨H, hh, ha₀, ha₁, h₀, h₁, hm⟩ := forward_tube (ℝ × ℝ) hr₀ hr₁
  obtain ⟨T, ht, heq⟩ := extend_compact_isotopy he (compact_tube _ _) hh
  have hs : e '' tube (ℝ × ℝ) r ⊆ O := image_subset_iff.mpr fun p hp ↦ hO _ (hu hp)
  refine ⟨T, fun t x hx ↦ ht _ _ fun h ↦ hx (hs h),
    fun t ↦ (heq t _).trans (congrArg e (ha₀ t)),
    fun t ↦ (heq t _).trans (congrArg e (ha₁ t)),
    h₀.mono fun p hp ↦ (heq 1 p).trans (congrArg e hp),
    h₁.mono fun p hp ↦ (heq 1 p).trans (congrArg e hp), fun s hs ↦ ?_⟩
  obtain ⟨u, hu, he', hlt⟩ := hm s hs
  exact ⟨u, hu, (heq 1 _).trans (congrArg e he'), hlt⟩

assert_standard_axioms forward_target

end TopologyByExample.FixedPointIndex.Cancellation.Three
