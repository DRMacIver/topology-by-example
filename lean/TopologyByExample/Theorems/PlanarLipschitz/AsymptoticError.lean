/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.ConnectedCriterion
public import TopologyByExample.Theorems.PlanarLipschitz.LimitMetric

/-!
# An integral test on the asymptotic distance errors of a self-map

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory

variable {K : Set ℂ} {f : K → K} {E : ℝ → ℝ} {ε : ℝ}

/-- It suffices to bound the upper limits of the distances of high
iterates at the successors of finite sums from a positive sequence. -/
theorem fixed_asymptotic_sums (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : Continuous f) {a : Stream' ℕ} (ha : ∀ i, 0 < a i)
    (hE : MonotoneOn E (Ioc 0 1)) (hp : ∀ t ∈ Ioc 0 1, 0 < E t)
    (hd : ¬IntegrableOn (fun t ↦ t / E t) (Ioc 0 1)) (hε : 0 < ε)
    (h : ∀ x y, dist x y ∈ Ioo 0 ε → SumBound a f x y (dist x y + E (dist x y))) :
    ∃ x, f x = x := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  obtain ⟨g, he, -, hl⟩ := select_metric_limit ha hf
  have hs := (small_error_iff_connected hk ho hE hp hd).mpr hc
  obtain ⟨x, hx⟩ := hs g ε hε fun x y hxy ↦ hl x y _ (h x y hxy)
  exact ⟨x, (he x).mp hx⟩

/-- The ordinary asymptotic error criterion, with arbitrary dependence
of the time bound on the pair and the tolerance. -/
theorem fixed_asymptotic_integral (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : Continuous f)
    (hE : MonotoneOn E (Ioc 0 1)) (hp : ∀ t ∈ Ioc 0 1, 0 < E t)
    (hd : ¬IntegrableOn (fun t ↦ t / E t) (Ioc 0 1)) (hε : 0 < ε)
    (h : ∀ x y, dist x y ∈ Ioo 0 ε → ∀ r > dist x y + E (dist x y),
      ∀ᶠ n : ℕ in atTop, dist (f^[n] x) (f^[n] y) ≤ r) :
    ∃ x, f x = x :=
  fixed_asymptotic_sums hk hc ho hf (a := fun _ ↦ 1) (fun _ ↦ one_pos)
    hE hp hd hε fun x y hxy ↦ sumBound_of_eventually (h x y hxy)

end TopologyByExample.PlanarLipschitz
