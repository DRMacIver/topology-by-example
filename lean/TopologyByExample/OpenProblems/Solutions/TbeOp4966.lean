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

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4966

open FrontierMined

/-- A compact connected CW-complex with torsion-free fundamental group and homological torsion. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA2x005TorsionFreeFundamentalGroupAndNotToH3894A4 :=
  ⟨KleinBottle, inferInstance, KleinBottle.compact, KleinBottle.connected,
    KleinBottle.cwComplexSpace, KleinBottle.torsionFreeFundamentalGroup,
    KleinBottle.not_torsionFreeHomology⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4966
