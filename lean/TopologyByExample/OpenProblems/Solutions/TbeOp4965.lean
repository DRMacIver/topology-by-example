/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Spaces.CWKlein

/-!
# The Klein bottle and torsion in first homology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4965

/-- An aspherical compact connected CW-complex with torsion in its homology. -/
theorem proved :
    FrontierMined.CompactConnectedCwComplexesRowMUA2x004AsphericalAndNotTorsionFreeHomology :=
  ⟨KleinBottle, inferInstance, KleinBottle.aspherical, KleinBottle.compact,
    KleinBottle.connected, KleinBottle.cwComplexSpace, KleinBottle.not_torsionFreeHomology⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4965
