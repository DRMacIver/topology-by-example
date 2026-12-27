/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.Regions
public import TopologyByExample.Theorems.SparseTwin031
public import TopologyByExample.Spaces.CWCircleBase
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.CWComplexExclusionsBase
import Mathlib.Analysis.Convex.Contractible

/-!
# The homotopy types of the two open parameter loci

Contract the plane factor of the interior and the real factor
of the exterior. This also computes the positive-degree homology
of the two open sets over any commutative coefficient ring.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology ContinuousMap

namespace TopologyByExample

open CWComplexes CWManifolds

namespace MandelbrotExterior

/-- The exterior has the homotopy type of the circle. -/
theorem homotopyEquiv_circle : Nonempty (HomotopyEquiv MandelbrotExterior Circle) :=
  ⟨homeomorph_cylinder.some.toHomotopyEquiv.trans prodHomotopyEquivOfContractibleRight⟩

/-- Winding around the Mandelbrot set gives an infinite cyclic fundamental group. -/
theorem fundamentalGroup_mulEquiv_int (x : MandelbrotExterior) :
    Nonempty (FundamentalGroup MandelbrotExterior x ≃* Multiplicative ℤ) := by
  obtain ⟨e⟩ := homotopyEquiv_circle
  obtain ⟨u⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int (e x)
  exact ⟨(homotopyEquivFundamentalGroupMulEquiv e x).trans u⟩

/-- One generator in degree one, with arbitrary coefficients. -/
theorem firstHomology_equiv (R : Type) [CommRing R] :
    Nonempty (SingularHomology R MandelbrotExterior 1 ≃ₗ[R] R) :=
  ⟨(homotopyEquivSingularHomologyEquiv R homotopyEquiv_circle.some 1).trans
    (singularHomologyCircleEquiv R).2.1⟩

/-- The exterior has no homology above degree one. -/
theorem subsingleton_higherHomology (R : Type) [CommRing R] (n : ℕ) :
    Subsingleton (SingularHomology R MandelbrotExterior (n + 2)) := by
  have := (singularHomologyCircleEquiv R).2.2 (n + 2) (by omega)
  exact (homotopyEquivSingularHomologyEquiv R homotopyEquiv_circle.some
    (n + 2)).toEquiv.subsingleton

/-- The exterior is aspherical. -/
theorem asphericalSpace : AsphericalSpace MandelbrotExterior :=
  (asphericalSpace_iff_of_homotopyEquiv homotopyEquiv_circle.some).mpr circle_aspherical

/-- The fundamental group is not finite. -/
theorem not_finiteFundamentalGroupSpace : ¬FiniteFundamentalGroupSpace MandelbrotExterior := by
  obtain ⟨x⟩ := nonempty
  obtain ⟨e⟩ := fundamentalGroup_mulEquiv_int x
  intro h
  have := h.out x
  exact Infinite.not_finite (α := ℤ) (Finite.of_equiv _ (e.toEquiv.trans Multiplicative.toAdd))

/-- All fundamental groups of the exterior are abelian. -/
theorem abelianFundamentalGroupSpace : AbelianFundamentalGroupSpace MandelbrotExterior :=
  (abelianFundamentalGroupSpace_iff_of_homotopyEquiv homotopyEquiv_circle.some).mpr
    circle_abelianFundamentalGroup

/-- No nonidentity element of the fundamental group has finite order. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace MandelbrotExterior :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv homotopyEquiv_circle.some).mpr
    circle_torsionFreeFundamentalGroup

/-- A loop around the Mandelbrot set survives in integral homology. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace MandelbrotExterior :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv homotopyEquiv_circle.some).not.mpr
    circle_not_trivialFirstHomology

/-- The fundamental group is finitely generated. -/
theorem finitelyGeneratedFundamentalGroupSpace :
    FinitelyGeneratedFundamentalGroupSpace MandelbrotExterior :=
  (Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff homeomorph_cylinder.some).mpr
    (prod_finitelyGeneratedFundamentalGroup_iff.mpr
      ⟨circle_finitelyGeneratedFundamentalGroup, simplyConnected_finitelyGeneratedFundamentalGroup⟩)

/-- The rational Euler characteristic of the exterior is zero. -/
theorem eulerCharacteristicZeroSpace : EulerCharacteristicZeroSpace MandelbrotExterior :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv homotopyEquiv_circle.some).mpr
    circle_eulerCharacteristicZero

/-- The exterior has no torsion in integral homology. -/
theorem torsionFreeHomologySpace : TorsionFreeHomologySpace MandelbrotExterior :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv homotopyEquiv_circle.some).mpr
    circle_torsionFreeHomology

/-- Its integral homology groups are finitely generated. -/
theorem finitelyGeneratedHomologySpace : FinitelyGeneratedHomologySpace MandelbrotExterior :=
  (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv homotopyEquiv_circle.some).mpr
    circle_finitelyGeneratedHomology

end MandelbrotExterior

namespace MandelbrotInterior

/-- The interior has the homotopy type of a countably infinite discrete space. -/
theorem homotopyEquiv_nat : Nonempty (HomotopyEquiv MandelbrotInterior ℕ) :=
  ⟨homeomorph_nat_prod_complex.some.toHomotopyEquiv.trans prodHomotopyEquivOfContractibleRight⟩

/-- The homology of the interior vanishes in all positive degrees. -/
theorem subsingleton_positiveHomology (R : Type) [CommRing R] (n : ℕ) :
    Subsingleton (SingularHomology R MandelbrotInterior (n + 1)) := by
  have : Subsingleton (SingularHomology R ℕ (n + 1)) :=
    totallyDisconnected_singularHomology_subsingleton R (by omega)
  exact (homotopyEquivSingularHomologyEquiv R homotopyEquiv_nat.some
    (n + 1)).toEquiv.subsingleton

/-- In particular integral first homology vanishes. -/
theorem trivialFirstHomologySpace : TrivialFirstHomologySpace MandelbrotInterior :=
  ⟨subsingleton_positiveHomology ℤ 0⟩

end MandelbrotInterior

end TopologyByExample
