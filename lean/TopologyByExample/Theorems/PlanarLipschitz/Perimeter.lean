/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Summation
public import TopologyByExample.Theorems.PlanarLipschitz.Enclosures
public import Mathlib.MeasureTheory.Measure.Hausdorff
import Mathlib.Tactic.Linarith

/-!
# A lower bound for the length of an enclosing frontier

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K U : Set ℂ} {f : ℂ → ℂ} {r : ℕ → ℝ} {n : ℕ}

/-- Distance from a fixed centre cannot increase Hausdorff length. A set
meeting circles over at least half an interval therefore has at least
that much length. -/
theorem radial_length {a : ℝ} {E : Set ℝ} {S : Set ℂ} {p : ℂ}
    (ha : 0 < a) (he : volume E ≠ ∞) (hl : volume.real E ≤ a / 2)
    (hs : μH[1] S ≠ ∞)
    (h : ∀ ρ ∈ Icc (2 * a) (3 * a) \ E, ∃ v ∈ sphere p ρ, v ∈ S) :
    a / 2 ≤ (μH[1] : Measure ℂ).real S := by
  let d := fun z : ℂ ↦ dist z p
  have hd : LipschitzWith 1 d := LipschitzWith.of_dist_le_mul fun x y ↦ by
    rw [NNReal.coe_one, one_mul]
    exact dist_dist_dist_le_left _ _ _
  have hb : volume (d '' S) ≤ μH[1] S := by
    simpa using hd.hausdorffMeasure_image_le zero_le_one S
  have hc : Icc (2 * a) (3 * a) ⊆ E ∪ d '' S := by
    intro ρ hρ
    refine or_iff_not_imp_left.mpr fun hn ↦ ?_
    obtain ⟨v, hv, hv'⟩ := h ρ ⟨hρ, hn⟩
    exact ⟨v, hv', mem_sphere.mp hv⟩
  have h₁ := (measureReal_mono hc
    (measure_union_lt_top he.lt_top (lt_of_le_of_lt hb hs.lt_top)).ne).trans
    (measureReal_union_le E (d '' S))
  rw [Real.volume_real_Icc_of_le (by linarith)] at h₁
  have h₂ : volume.real (d '' S) ≤ (μH[1] : Measure ℂ).real S :=
    ENNReal.toReal_mono hs hb
  linarith

/-- Each scale gives a separate contribution to the length, even for an
enclosure with irregular boundary and multiple components. -/
theorem Displacement.frontier_length (D : Displacement K f) (s : Scales K f r)
    (hR : ∀ i < n, 2 * r i ≤ D.R) (ho : IsOpen U) (hu : Bornology.IsBounded U)
    (hk : K ⊆ U) (hf : frontier U ⊆ thickening (r 0) K) (hfin : μH[1] (frontier U) ≠ ∞) :
    n * (D.a / 2) ≤ (μH[1] : Measure ℂ).real (frontier U) := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [Nat.cast_zero, zero_mul]
    exact measureReal_nonneg
  obtain ⟨ε, he, hs⟩ := D.compact.exists_thickening_subset_open ho hk
  let δ := min ε (r 0 / 2)
  have hδ : 0 < δ := lt_min he (by linarith [s.start])
  have hδ' : 2 * δ ≤ r 0 := by linarith [show δ ≤ r 0 / 2 from min_le_right _ _]
  have hsub := (thickening_mono (show δ ≤ ε from min_le_left _ _) K).trans hs
  obtain ⟨p, g, h⟩ := D.tests s hδ hδ' hn hR
  refine add_layers isClosed_frontier.measurableSet hfin (fun i hi ↦ (h i hi).cont) ?_
  intro j hj
  have hb : 16 * r j ≤ D.a := by linarith [hR j hj, D.radius_small, s.pos j]
  refine radial_length (p := p j) D.pos (Scales.excluded_finite p r j)
    (s.excluded_length p hb) (measure_ne_top_of_subset layer_subset hfin) ?_
  exact fun _ hρ ↦ layer_frontier ho hu hk hsub hf hδ
    (by linarith [s.mono (Nat.zero_le j)]) s.mono hδ'
    (by linarith [D.radius_unit, hR j hj]) (fun _ hi ↦ h _ (lt_of_le_of_lt hi hj)) hρ

/-- Every bounded open enclosure with frontier close to the continuum
has Hausdorff length at least proportional to the number of scales. -/
theorem perimeter_per_scale (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : ContinuousOn f K) (hm : MapsTo f K K) (hn : ∀ x ∈ K, f x ≠ x) :
    ∃ c > 0, ∃ R > 0, ∀ r : ℕ → ℝ, Scales K f r →
      ∀ n : ℕ, (∀ i < n, r i ≤ R) →
        ∀ U : Set ℂ, IsOpen U → Bornology.IsBounded U → K ⊆ U →
          frontier U ⊆ thickening (r 0) K →
            ENNReal.ofReal (c * n) ≤ μH[1] (frontier U) := by
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf hm hn
  refine ⟨D.a / 2, by linarith [D.pos], D.R / 2, by linarith [D.radius_pos], ?_⟩
  intro r s n hR U hU hu hsub hfront
  by_cases hfin : μH[1] (frontier U) = ∞
  · rw [hfin]
    exact le_top
  rw [ENNReal.ofReal_le_iff_le_toReal hfin, mul_comm]
  exact D.frontier_length s (fun i hi ↦ by linarith [hR i hi]) hU hu hsub hfront hfin

end TopologyByExample.PlanarLipschitz
