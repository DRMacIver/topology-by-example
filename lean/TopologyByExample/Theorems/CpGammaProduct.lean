/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpSum
public import TopologyByExample.Theorems.GammaPair

/-!
# A product of two Fréchet–Urysohn pointwise spaces under CH

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.PointwiseFunctionSpace

/-- Under CH two Tychonoff domains give Fréchet–Urysohn real function spaces
whose product fails to be Fréchet–Urysohn. -/
theorem exists_not_frechet_prod_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ X Y : Type, ∃ (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      T35Space X ∧ T35Space Y ∧ FrechetUrysohnSpace (PointwiseFunctionSpace X ℝ) ∧
      FrechetUrysohnSpace (PointwiseFunctionSpace Y ℝ) ∧
      ¬ FrechetUrysohnSpace (PointwiseFunctionSpace X ℝ × PointwiseFunctionSpace Y ℝ) := by
  obtain ⟨X, Y, tx, ty, hx, hy, gx, gy, gn⟩ := GammaPair.exists_pair hCH
  exact ⟨X, Y, tx, ty, hx, hy, frechet_iff_gerlitsNagy.mpr gx, frechet_iff_gerlitsNagy.mpr gy,
    fun h ↦ gn (frechet_prod_iff_gerlitsNagy_sum.mp h)⟩

end TopologyByExample.PointwiseFunctionSpace
