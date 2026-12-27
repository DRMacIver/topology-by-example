/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WatsonMeta
public import TopologyByExample.OpenProblems.SetTheoreticFlagship

/-!
# Watson's Problem 17 under diamond for stationary systems

Apply the locally compact normal meta-Lindelöf theorem to the point-finite
open refinements supplied by metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.WatsonMetacompact

/-- Under diamond for stationary systems every normal locally compact metacompact
Hausdorff space is paracompact. This is the positive direction of TBE-OP-0273. -/
theorem op0273 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    SetTheoreticFlagship.WatsonLocallyCompactNormalMetacompactParacompact := by
  intro X _ _ _ _ _
  exact Watson.paracompact_metacompact h

end TopologyByExample.OpenProblems.Solutions.WatsonMetacompact
