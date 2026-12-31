/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Logarithmic
public import TopologyByExample.Theorems.PlanarLipschitz.Holder
public import TopologyByExample.Theorems.PlanarLipschitz.Expansion
public import TopologyByExample.Theorems.PlanarLipschitz.Subspaces

/-!
# Fixed-point criteria in the restricted Euclidean metric

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped NNReal ENNReal

variable {K : Set ℂ} {f : K → K} {L p : ℝ≥0}

theorem ambient_lipschitz (hf : LipschitzWith L f) :
    LipschitzOnWith L (ambient f) K := by
  intro x hx y hy
  rw [ambient_apply f hx, ambient_apply f hy]
  exact hf ⟨x, hx⟩ ⟨y, hy⟩

theorem ambient_holder (hf : HolderWith L p f) :
    HolderOnWith L p (ambient f) K := by
  intro x hx y hy
  rw [ambient_apply f hx, ambient_apply f hy]
  exact hf ⟨x, hx⟩ ⟨y, hy⟩

/-- The area criterion for a Lipschitz map of the continuum into itself,
in the Euclidean subspace metric. -/
theorem fixed_lipschitz (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : LipschitzWith L f)
    (h : liminf (fun δ : ℝ ↦ volume (thickening δ K \ K) /
      ENNReal.ofReal (δ * Real.log (1 / δ))) (𝓝[>] 0) = 0) :
    ∃ x, f x = x :=
  subtype_fixed (fixed_of_small_area hk hc ho (ambient_lipschitz hf) (ambient_maps f) h)

/-- The corresponding area criterion for every positive Hölder exponent. -/
theorem fixed_holder_subspace (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : HolderWith L p f) (hp : 0 < p)
    (h : ∀ c > 0, ∃ᶠ δ in 𝓝[>] (0 : ℝ),
      volume.real (thickening δ K \ K) < c * δ * Real.log (Real.log (1 / δ))) :
    ∃ x, f x = x :=
  subtype_fixed (fixed_holder hk hc ho (ambient_holder hf) hp (ambient_maps f) h)

/-- A nonexpansive self-map has a fixed point without any area hypothesis. -/
theorem fixed_one_lipschitz (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : LipschitzWith 1 f) :
    ∃ x, f x = x := by
  refine subtype_fixed (fixed_nonexpansive hk hc ho (ambient_maps f) zero_lt_one ?_)
  intro x hx y hy _
  simpa only [NNReal.coe_one, one_mul] using (ambient_lipschitz hf).dist_le_mul x hx y hy

end TopologyByExample.PlanarLipschitz
