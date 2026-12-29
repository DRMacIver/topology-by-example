/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OctonionProducts.Examples
public import TopologyByExample.Theorems.CompactGroup.ThirdHomologyCircle

/-!
# Products with cyclic third homology and torsion in fifth homology

The dimension obstruction and its variant for a circle factor show that
neither product admits a compatible topological group structure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.CWGTwo.SevenProduct

open CWComplexes CWManifolds

attribute [local instance] atlas connected cells circle_cwComplexSpace

/-- The product of G₂ and four seven-spheres admits no topological group structure. -/
theorem not_group : ¬AdmitsTopologicalGroupStructure Space := by
  have : FiniteDimensionalSpace Space := cw_compact_finiteDimensional
  exact CompactGroup.not_group_of_forty_two_chart dim
    (isAddCyclic_of_surjective thirdEquiv.symm thirdEquiv.symm.surjective)

/-- The same remains true after adjoining a circle. -/
theorem circle_not_group : ¬AdmitsTopologicalGroupStructure (Circle × Space) := by
  have : CWComplexSpace (Circle × Space) := prod_cwComplex_of_locallyCompact_left
  have : FiniteDimensionalSpace (Circle × Space) := cw_compact_finiteDimensional
  exact CompactGroup.not_group_circle_of_forty_two_chart dim
    (isAddCyclic_of_surjective circleThirdEquiv.symm circleThirdEquiv.symm.surjective)

end TopologyByExample.CWGTwo.SevenProduct
