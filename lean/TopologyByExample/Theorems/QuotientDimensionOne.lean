/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MooreFactor
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Spaces.LeafBundle011
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.ClosedRetracts

/-!
# Lifting dimension-one homotopy results through the Kolmogorov quotient

A section presents the Kolmogorov quotient as a retract, so a finite open
shrinking on the domain restricts to a shrinking on the quotient. When
the quotient is weak Hausdorff the dendrite factorization and the mapping
cone argument apply there. The quotient map is a homotopy equivalence.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set SeparationQuotient

namespace TopologyByExample.KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]

/-- Asphericity is unchanged by identifying indistinguishable points. -/
theorem asphericalSpace_iff : AsphericalSpace (SeparationQuotient X) ↔ AsphericalSpace X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact (CWComplexes.asphericalSpace_iff_of_homotopyEquiv e).symm

/-- The fundamental groups are torsion-free exactly when those of the quotient are. -/
theorem torsionFreeFundamentalGroupSpace_iff :
    TorsionFreeFundamentalGroupSpace (SeparationQuotient X) ↔
      TorsionFreeFundamentalGroupSpace X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact (CWComplexes.torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).symm

variable [DimAtMostOneSpace X]

private theorem quotient_dim : DimAtMostOneSpace (SeparationQuotient X) :=
  ⟨CoveringDimLe.of_retract (DimAtMostOneSpace.out (X := X))
    ⟨mkSection, continuous_mkSection⟩ ⟨mk, continuous_mk⟩ mk_mkSection⟩

/-- The dimension-one conclusions need weak Hausdorffness only after
passing to the Kolmogorov quotient. -/
theorem homotopy_of_weakHausdorff [WeakHausdorffSpace (SeparationQuotient X)] :
    AsphericalSpace X ∧ TorsionFreeFundamentalGroupSpace X := by
  have := quotient_dim (X := X)
  exact ⟨asphericalSpace_iff.mp MonotoneLight.aspherical,
    torsionFreeFundamentalGroupSpace_iff.mp MonotoneLight.torsionFree⟩

variable [R1Space X]

omit [DimAtMostOneSpace X] in
private theorem quotient_weak : WeakHausdorffSpace (SeparationQuotient X) :=
  ⟨fun _ _ _ _ _ hf ↦ (isCompact_range hf).isClosed⟩

/-- Every preregular space of dimension at most one is aspherical. -/
theorem aspherical_of_r1 : AsphericalSpace X := by
  have := quotient_weak (X := X)
  exact homotopy_of_weakHausdorff.1

/-- A preregular space of dimension at most one has torsion-free fundamental groups. -/
theorem torsionFree_of_r1 : TorsionFreeFundamentalGroupSpace X := by
  have := quotient_weak (X := X)
  exact homotopy_of_weakHausdorff.2

end TopologyByExample.KolmogorovQuotient
