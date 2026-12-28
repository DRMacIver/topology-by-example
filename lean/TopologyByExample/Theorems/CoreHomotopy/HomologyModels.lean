/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreHomotopy.Finite
import TopologyByExample.Theorems.CoreHomotopy.Acyclic
import TopologyByExample.Spaces.CWDegreeHomology
import TopologyByExample.Spaces.PeriodicDoubleProfile
import TopologyByExample.Theorems.LocalProperties

/-!
# Two independent obstructions in higher integral homology

The periodic double has a non-finitely generated torsion-free second
homology group. The finite order with a degree-two attachment has torsion
in higher integral homology. Both spaces are aspherical, have trivial
first homology and retain finite total rational homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreHomotopy

open TopologicalSpace
open scoped Function

/-- The periodic double fails just finite generation of total integral homology. -/
theorem periodic : Realized true true true false true true 2 := by
  have := PeriodicDouble.countable
  have := PeriodicDouble.t0
  have := PeriodicDouble.locallyFinite
  have := LocallyFiniteSpace.alexandrov (X := PeriodicDouble.Space)
  apply Signs.realized (X := PeriodicDouble.Space)
  exact ⟨iff_of_true PeriodicDouble.aspherical rfl,
    iff_of_true PeriodicDouble.finitelyGeneratedFundamentalGroup rfl,
    iff_of_true PeriodicDouble.torsionFreeFundamentalGroup rfl,
    iff_of_false PeriodicDouble.not_finitelyGeneratedHomology Bool.false_ne_true,
    iff_of_true PeriodicDouble.torsionFreeHomology rfl,
    iff_of_true PeriodicDouble.trivialFirst rfl, PeriodicDouble.euler⟩

open FinitePoset.DoubleCylinder.Degree

/-- The finite degree-two model fails just torsion-freeness of integral homology. -/
theorem degree : Realized true true true true false true 1 := by
  have : T0Space Model := FinitePoset.t0Space_of_isUpperSet
  have := model_connected
  obtain ⟨hr, hq, ht⟩ := homology
  exact (finite_aspherical model_aspherical (iff_of_false ht Bool.false_ne_true)
    (iff_of_true hq rfl) (euler_acyclic hr)).realized

end TopologyByExample.CoreHomotopy
