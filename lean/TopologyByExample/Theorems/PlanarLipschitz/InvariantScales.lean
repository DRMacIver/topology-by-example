/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Restriction
public import TopologyByExample.Theorems.PlanarLipschitz.Area
public import TopologyByExample.Theorems.PlanarLipschitz.Perimeter
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Uniform scale bounds on invariant subcontinua

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K : Set ℂ} {f : ℂ → ℂ}

/-- One pair of constants works for every nonempty invariant subcontinuum.
The chosen scales may be adapted to the restriction to that subcontinuum. -/
theorem Displacement.invariant_bounds (D : Displacement K f) :
    ∃ c > 0, ∃ R > 0, ∀ S ⊆ K, IsCompact S → IsConnected S → MapsTo f S S →
      ∀ r : ℕ → ℝ, Scales S f r → ∀ n : ℕ, (∀ i < n, r i ≤ R) →
        (∀ δ > 0, δ ≤ r 0 → c * δ * n ≤ volume.real (thickening δ S \ S)) ∧
        ∀ U : Set ℂ, IsOpen U → Bornology.IsBounded U → S ⊆ U →
          frontier U ⊆ thickening (r 0) S →
            ENNReal.ofReal (c * n) ≤ μH[1] (frontier U) := by
  let c := min (Real.pi * D.a / 24) (D.a / 2)
  have hpos : 0 < c := lt_min (div_pos (mul_pos Real.pi_pos D.pos) (by norm_num))
    (half_pos D.pos)
  refine ⟨c, hpos, D.R / 2, half_pos D.radius_pos, ?_⟩
  intro S hs hk hc hm r s n hR
  obtain ⟨E, he, ha, _⟩ := D.restrict hs hk hc hm
  have hr (i) (hi : i < n) : 2 * r i ≤ E.R := by linarith [hR _ hi]
  have hn : 0 ≤ (n : ℝ) := Nat.cast_nonneg _
  constructor
  · intro δ hδ hδ'
    have h := E.collar_area s (show 0 < δ / 3 by linarith) (by linarith) hr
    rw [collar, show 3 * (δ / 3) = δ by ring] at h
    have hle : c ≤ Real.pi * E.a / 24 := by
      refine (min_le_left _ _).trans ?_
      linarith [mul_le_mul_of_nonneg_left ha Real.pi_pos.le]
    linarith [mul_le_mul_of_nonneg_right hle (mul_nonneg hδ.le hn)]
  intro U hU hu hsub hfront
  by_cases hfin : μH[1] (frontier U) = ∞
  · rw [hfin]
    exact le_top
  rw [ENNReal.ofReal_le_iff_le_toReal hfin, mul_comm]
  refine le_trans (mul_le_mul_of_nonneg_left ?_ hn)
    (E.frontier_length s hr hU hu hsub hfront hfin)
  exact (min_le_right _ _).trans (by linarith)

end TopologyByExample.PlanarLipschitz
