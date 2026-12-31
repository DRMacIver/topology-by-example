/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SevenSphere.Projective
public import TopologyByExample.Spaces.SevenSphere.Sphere
import TopologyByExample.Theorems.SevenSphere.ProductObstruction
import TopologyByExample.Spaces.CWCompactLandmarks

/-!
# Circle products with the seven-sphere and projective seven-space

Both products are homogeneous H-spaces. Their common seven-dimensional
simply connected covering factor obstructs a topological group structure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Topology

namespace TopologyByExample

open CWComplexes CWManifolds

attribute [local instance] circle_cwComplexSpace SevenSphere.simplyConnectedSpace
  SevenSphere.cwComplexSpace SevenProjective.cwComplexSpace

/-- The circle times the seven-sphere is not a topological group. -/
public theorem SevenSphere.circle_not_group :
    ¬AdmitsTopologicalGroupStructure (Circle × EuclSphere 7) := by
  have : CWComplexSpace (Circle × EuclSphere 7) := prod_cwComplex_of_locallyCompact_left
  have : FiniteDimensionalSpace (Circle × EuclSphere 7) := cw_compact_finiteDimensional
  let e := Homeomorph.refl (EuclSphere 7)
  exact CompactGroup.not_group_circle_of_seven_cover
    (isLocalHomeomorph_iff_isCoveringMap.mp e.isLocalHomeomorph) e.surjective

/-- Products with a circle preserve torsion-free homology. -/
public theorem SevenSphere.circle_torsionFreeHomologySpace :
    TorsionFreeHomologySpace (Circle × EuclSphere 7) := by
  have := SevenSphere.torsionFreeHomologySpace
  exact circleProd_torsionFreeHomology _

/-- The circle times real projective seven-space is not a topological group. -/
public theorem SevenProjective.circle_not_group :
    ¬AdmitsTopologicalGroupStructure (Circle × SevenProjective.Space) := by
  have : CWComplexSpace (Circle × SevenProjective.Space) :=
    prod_cwComplex_of_locallyCompact_left
  have : FiniteDimensionalSpace (Circle × SevenProjective.Space) := cw_compact_finiteDimensional
  exact CompactGroup.not_group_circle_of_seven_cover
    SevenProjective.cover.isCoveringMap SevenProjective.cover.surjective

end TopologyByExample
