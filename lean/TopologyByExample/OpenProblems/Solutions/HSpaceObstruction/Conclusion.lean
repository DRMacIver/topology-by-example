/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Euler
public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.OpenProblems.FrontierMined.NamedRS

/-!
# H-space obstructions for the sphere and the projective plane

Both surfaces have nonzero reduced integral homology and nonzero Euler characteristic.
Only the sphere has positive rational Betti numbers above degree zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

open CWComplexes CWManifolds FrontierMined

/-- A nonacyclic compact connected CW H-space cannot have nonzero Euler characteristic. -/
theorem solve4971 :
    ¬CompactConnectedCwComplexesRowMUA3x010HSpaceAndNotAcyclicAndNotEulerCharaH57C081 := by
  rintro ⟨X, _, hnacyclic, _, _, _, hneuler, _⟩
  exact hneuler (euler_zero_of_nonacyclic hnacyclic)

/-- The obstruction over fields excludes an H-space structure on the real projective plane,
as asked in TBE-OP-5717. -/
theorem solve5717 : ¬PartialMatchRealProjectivePlaneHasHSpace := by
  intro hRP2
  have : AdmitsHSpaceStructure RealProjectivePlane := hRP2
  have : CompactSpace RealProjectivePlane := RealProjectivePlane.compactSpace
  have : CWComplexSpace RealProjectivePlane := realProjectivePlane_cwComplexSpace
  have : PathConnectedSpace RealProjectivePlane :=
    realProjectivePlane_rationallyAcyclic.pathConnected
  exact realProjectivePlane_not_eulerCharacteristicZero
    (euler_zero_of_nonacyclic realProjectivePlane_not_acyclic)

/-- The obstruction over fields excludes an H-space structure on the two-sphere. -/
theorem sphere_obstruction : ¬AdmitsHSpaceStructure (EuclSphere 2) := by
  intro hSphere
  have : PathConnectedSpace (EuclSphere 2) := euclSphere_pathConnected 1
  have : CWComplexSpace (EuclSphere 2) := sphere_cwComplexSpace
  exact sphere_not_eulerCharacteristicZero (euler_zero_of_nonacyclic sphere_not_acyclic)

/-- The two-sphere does not admit an H-space multiplication (TBE-OP-5756). -/
theorem solve5756 : ¬PartialMatchSphereHasHSpace := sphere_obstruction

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
