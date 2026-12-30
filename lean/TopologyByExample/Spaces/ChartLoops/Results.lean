/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartLoops.Atlases
public import TopologyByExample.Spaces.RudinDiagonal.Continuum
public import TopologyByExample.Theorems.ChartLoops.Aspherical
public import TopologyByExample.Theorems.ChartLoops.Algebra

/-!
# Homotopy and integral homology of the two Rudin surfaces

Both surfaces have free fundamental groups of rank continuum,
free abelian first homology of the same rank, and vanishing higher
homology and homotopy groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

namespace Rudin

open Cardinal

/-- The common index set has cardinality continuum. -/
theorem size : #Stage = 𝔠 := (mk_congr stage.symm).trans (mk_Ioo_real zero_lt_one)

/-- The full calculation at all basepoints. -/
def Calculation (X : Type) [TopologicalSpace X] : Prop :=
  #Stage = 𝔠 ∧ (∀ x : X, Nonempty (FundamentalGroup X x ≃* FreeGroup Stage)) ∧
    AsphericalSpace X ∧ Nonempty (SingularHomology ℤ X 1 ≃ₗ[ℤ] (Stage →₀ ℤ)) ∧
    ∀ (R : Type) [CommRing R] (n : ℕ), Subsingleton (SingularHomology R X (n + 2))

/-- A common argument for either version of the construction. -/
theorem Atlas.calculation {X : Type} [TopologicalSpace X] (A : Atlas X) : Calculation X := by
  have := A.local_paths
  exact ⟨size, A.cover.free, A.cover.aspherical, A.cover.first, fun R _ ↦ A.cover.higher R⟩

namespace Original

/-- The fundamental group and the positive-degree homology and homotopy groups. -/
theorem calculation : Calculation RudinManifold.Space := original.calculation

/-- All homotopy groups above degree one vanish. -/
theorem aspherical : AsphericalSpace RudinManifold.Space := calculation.2.2.1

/-- Fundamental groups have no nontrivial elements of finite order. -/
theorem torsion_free : TorsionFreeFundamentalGroupSpace RudinManifold.Space :=
  original.cover.torsion_free

/-- Two distinct generators fail to commute. -/
theorem not_abelian : ¬ AbelianFundamentalGroupSpace RudinManifold.Space :=
  original.cover.not_abelian

/-- Each fundamental group has infinite rank. -/
theorem not_fg_pi : ¬ FinitelyGeneratedFundamentalGroupSpace RudinManifold.Space :=
  original.cover.not_fg_pi

/-- First homology has nonempty basis. -/
theorem not_trivial : ¬ TrivialFirstHomologySpace RudinManifold.Space :=
  original.cover.not_trivial

/-- First homology has infinite rank. -/
theorem not_fg_homology : ¬ FinitelyGeneratedHomologySpace RudinManifold.Space :=
  original.cover.not_fg_homology

/-- All integral homology groups are torsion-free. -/
theorem torsion_free_homology : TorsionFreeHomologySpace RudinManifold.Space :=
  original.cover.torsion_free_homology

end Original

namespace Translated

/-- The fundamental group and the positive-degree homology and homotopy groups. -/
theorem calculation : Calculation RudinDiagonal.Surface := translated.calculation

/-- All homotopy groups above degree one vanish. -/
theorem aspherical : AsphericalSpace RudinDiagonal.Surface := calculation.2.2.1

/-- Fundamental groups have no nontrivial elements of finite order. -/
theorem torsion_free : TorsionFreeFundamentalGroupSpace RudinDiagonal.Surface :=
  translated.cover.torsion_free

/-- Two distinct generators fail to commute. -/
theorem not_abelian : ¬ AbelianFundamentalGroupSpace RudinDiagonal.Surface :=
  translated.cover.not_abelian

/-- Each fundamental group has infinite rank. -/
theorem not_fg_pi : ¬ FinitelyGeneratedFundamentalGroupSpace RudinDiagonal.Surface :=
  translated.cover.not_fg_pi

/-- First homology has nonempty basis. -/
theorem not_trivial : ¬ TrivialFirstHomologySpace RudinDiagonal.Surface :=
  translated.cover.not_trivial

/-- First homology has infinite rank. -/
theorem not_fg_homology : ¬ FinitelyGeneratedHomologySpace RudinDiagonal.Surface :=
  translated.cover.not_fg_homology

/-- All integral homology groups are torsion-free. -/
theorem torsion_free_homology : TorsionFreeHomologySpace RudinDiagonal.Surface :=
  translated.cover.torsion_free_homology

end Translated

end Rudin

end TopologyByExample.ChartLoops
