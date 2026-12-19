/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointQuotient
public import TopologyByExample.Theorems.CompactCircleSemilocal
import TopologyByExample.Spaces.LeafBundle011
import TopologyByExample.Theorems.CompactCircleCriteria
import TopologyByExample.Theorems.CurveHomology
import TopologyByExample.Theorems.CWCompact1D
import all TopologyByExample.Theorems.DendriteRecognition
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Dimension one and the retraction onto closed points

A continuous choice of closed specialisations makes the inclusion of the
closed points a homotopy equivalence. The closed points inherit the covering
dimension bound by retraction. Their Hausdorff topology allows the use of the
dimension-one results on homotopy, homology and small loops.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.ClosedPointRetraction

variable {X : Type*} [TopologicalSpace X] (h : ClosedPointRetraction X)

/-- The retraction is a homotopy equivalence, with inverse the inclusion.
Each point moves to its closed specialisation at the final instant. -/
def homotopyEquiv : ContinuousMap.HomotopyEquiv X (Points X) := by
  let f : C(X, Points X) := ⟨h.r, h.continuous⟩
  let g : C(Points X, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have he : f.comp g = ContinuousMap.id (Points X) := ContinuousMap.ext h.fixes
  exact ⟨f, g, (SpecializationContractions.homotopic_of_specializes
    (f := ContinuousMap.id X) (g := g.comp f) h.specializes).symm,
    he.symm ▸ ContinuousMap.Homotopic.refl _⟩

include h

/-- The subspace of closed points is weak Hausdorff. -/
theorem weakHausdorff : WeakHausdorffSpace (Points X) := by
  have := h.t2
  exact ⟨fun _ _ _ _ _ hf ↦ (isCompact_range hf).isClosed⟩

variable [DimAtMostOneSpace X]

/-- Restrict a shrinking of a pulled-back cover along the inclusion. -/
theorem dimAtMostOne : DimAtMostOneSpace (Points X) :=
  ⟨CoveringDimLe.of_retract (DimAtMostOneSpace.out (X := X))
    ⟨Subtype.val, continuous_subtypeVal⟩ ⟨h.r, h.continuous⟩ h.fixes⟩

/-- All higher homotopy groups vanish. -/
theorem aspherical : AsphericalSpace X := by
  have := h.weakHausdorff
  have := h.dimAtMostOne
  exact (CWComplexes.asphericalSpace_iff_of_homotopyEquiv h.homotopyEquiv).mpr
    MonotoneLight.aspherical

/-- Every fundamental group is torsion-free. -/
theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X := by
  have := h.weakHausdorff
  have := h.dimAtMostOne
  exact (CWComplexes.torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv h.homotopyEquiv).mpr
    MonotoneLight.torsionFree

/-- Integral singular homology is torsion-free in all degrees. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace X := by
  have := h.weakHausdorff
  have := h.dimAtMostOne
  exact (CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv h.homotopyEquiv).mpr
    CurveHomology.torsionFree

/-- Vanishing first homology gives finite fundamental groups at every basepoint. -/
theorem finite_of_trivial [ht : TrivialFirstHomologySpace X] : FiniteFundamentalGroupSpace X := by
  have := h.weakHausdorff
  have := h.dimAtMostOne
  have := (CWComplexes.trivialFirstHomologySpace_iff_of_homotopyEquiv h.homotopyEquiv).mp ht
  constructor
  intro x
  have := DendriteCriteria.weak_finite_of_trivial.out (h.homotopyEquiv x)
  exact Finite.of_injective _
    (CWComplexes.homotopyEquivFundamentalGroupMulEquiv h.homotopyEquiv x).injective

/-- Pull back neighbourhoods detecting small loops from the closed points. -/
theorem semiSimple (R : Type) [CommRing R] [Nontrivial R]
    (hf : Module.Finite R (SingularHomology R X 1)) : LocalHomotopy.SemiSimple X := by
  have := h.weakHausdorff
  have := h.dimAtMostOne
  exact DendriteCriteria.semiSimple_of_homotopyEquiv h.homotopyEquiv
    (DendriteCriteria.weak_semiSimple R
      (Module.Finite.equiv (homotopyEquivSingularHomologyEquiv R h.homotopyEquiv 1)))

/-- Finite generation of integral homology gives semilocal simple connectivity. -/
theorem semiSimple_of_fg_homology [hf : FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  h.semiSimple ℤ (hf.fg 1)

/-- Euler characteristic zero includes finite-dimensional first rational homology. -/
theorem semiSimple_of_euler [he : EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X := by
  obtain ⟨_, _, hfg, _⟩ := he.out
  exact h.semiSimple ℚ (hfg 1)

/-- Path connectedness lets us use finite generation of the fundamental group. -/
theorem semiSimple_of_fg_pi [PathPreconnectedSpace X] [FinitelyGeneratedFundamentalGroupSpace X] :
    LocalHomotopy.SemiSimple X := by
  intro x
  have : Nonempty X := ⟨x⟩
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  exact h.semiSimple ℤ PolishSpaces.fg_first_of_fg_pi x

end TopologyByExample.ClosedPointRetraction
