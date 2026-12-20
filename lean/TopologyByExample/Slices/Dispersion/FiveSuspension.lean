/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Polyhedra
public import TopologyByExample.Spaces.CWSuspendedPlane
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A prism with higher homological torsion

Suspending the real projective plane raises its integral torsion to degree
two and makes it simply connected. Thickening it by the interval preserves
these features and gives the required attachment point for a bouquet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open scoped unitInterval

namespace TopologyByExample.PilotPolyhedra

open CWComplexes PolishSpaces

/-- The suspension of the projective plane gives a block with both positive signs. -/
theorem suspended : PrismData (I × SuspendedPlane) true true := by
  have := SuspendedPlane.cwComplexSpace
  have := SuspendedPlane.compact
  have := SuspendedPlane.rational
  have := SuspendedPlane.simply
  have : Nontrivial SuspendedPlane := by
    by_contra hn
    have : Subsingleton SuspendedPlane := not_nontrivial_iff_subsingleton.mp hn
    have : ContractibleSpace SuspendedPlane := CWComplexes.nonempty_subsingleton_contractible
    have : AcyclicSpace SuspendedPlane := contractible_acyclic
    exact SuspendedPlane.torsion acyclic_torsionFreeHomology
  exact prism (by simpa using simplyConnected_torsionFreeFundamentalGroup (X := SuspendedPlane))
    (by simpa using SuspendedPlane.trivialFirst)

/-- Both the suspension and the thickened space are simply connected. -/
theorem suspended_simply : SimplyConnectedSpace (I × SuspendedPlane) := by
  have := unitInterval_contractible
  exact prod_simplyConnected_iff.mpr ⟨contractible_simplyConnected, SuspendedPlane.simply⟩

/-- Projection onto the suspension preserves the obstruction in integral homology. -/
theorem suspended_torsion : ¬TorsionFreeHomologySpace (I × SuspendedPlane) := by
  have := unitInterval_contractible
  exact fun h ↦ SuspendedPlane.torsion
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv
      (prodContractibleSndHomotopyEquiv I SuspendedPlane)).mp h)

assert_standard_axioms suspended
assert_standard_axioms suspended_simply
assert_standard_axioms suspended_torsion

end TopologyByExample.PilotPolyhedra
