/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Summation
public import TopologyByExample.Theorems.PlanarLipschitz.Discs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# A lower area bound proportional to the number of scales

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K : Set ℂ} {f : ℂ → ℂ} {δ : ℝ} {r : ℕ → ℝ} {n : ℕ}

/-- Every controlled scale accounts for a separate contribution to the
area of the same collar. -/
theorem Displacement.collar_area (D : Displacement K f) (s : Scales K f r)
    (hδ : 0 < δ) (hδ' : 2 * δ ≤ r 0) (hR : ∀ i < n, 2 * r i ≤ D.R) :
    n * (Real.pi * D.a * δ / 8) ≤ volume.real (collar K δ) := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [Nat.cast_zero, zero_mul]
    exact measureReal_nonneg
  obtain ⟨p, g, h⟩ := D.tests s hδ hδ' hn hR
  have hs : MeasurableSet (collar K δ) :=
    (isOpen_thickening.sdiff D.compact.isClosed).measurableSet
  have hfin : volume (collar K δ) ≠ ∞ :=
    measure_ne_top_of_subset sdiff_subset D.compact.isBounded.thickening.measure_lt_top.ne
  refine add_layers hs hfin (fun i hi ↦ (h i hi).cont) ?_
  intro j hj
  have hb : 16 * r j ≤ D.a := by linarith [hR j hj, D.radius_small, s.pos j]
  refine radial_area (p := p j) D.pos hδ (Scales.excluded_finite p r j)
    (s.excluded_length p hb)
    (measure_ne_top_of_subset layer_subset hfin) ?_
  exact fun _ hρ ↦ layer_disc hδ (by linarith [s.mono (Nat.zero_le j)]) s.mono hδ'
    (by linarith [D.radius_unit, hR j hj]) (fun _ hi ↦ h _ (lt_of_le_of_lt hi hj)) hρ

/-- A continuous counterexample forces an exterior area bound for every
finite succession of scales compatible with its modulus of continuity. -/
theorem area_per_scale (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : ContinuousOn f K) (hm : MapsTo f K K) (hn : ∀ x ∈ K, f x ≠ x) :
    ∃ c > 0, ∃ R > 0, ∀ δ > 0, ∀ r : ℕ → ℝ, Scales K f r → δ ≤ r 0 →
      ∀ n : ℕ, (∀ i < n, r i ≤ R) →
        c * δ * n ≤ volume.real (thickening δ K \ K) := by
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf hm hn
  refine ⟨Real.pi * D.a / 24, div_pos (mul_pos Real.pi_pos D.pos) (by norm_num),
    D.R / 2, by linarith [D.radius_pos], ?_⟩
  intro δ hδ r s hs n hR
  have h := D.collar_area (n := n) s (show 0 < δ / 3 by linarith)
    (by linarith) (fun i hi ↦ by linarith [hR i hi])
  rw [collar, show 3 * (δ / 3) = δ by ring] at h
  linarith

end TopologyByExample.PlanarLipschitz
