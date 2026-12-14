/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.Spaces.CWSuspendedPlane

/-!
# A simply connected example with integral homology torsion

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4976

open FrontierMined

/-- The suspension of the projective plane has trivial first homology and torsion in degree two. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA2x015TrivialFirstHomologyAndNotTorsionFrH879AE5 :=
  ⟨SuspendedPlane, inferInstance, SuspendedPlane.compact, SuspendedPlane.connected,
    SuspendedPlane.cwComplexSpace, SuspendedPlane.torsion, SuspendedPlane.trivialFirst⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4976
