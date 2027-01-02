/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Foundations.Requirements
public import TopologyByExample.Foundations.Menger
public import TopologyByExample.Forcing.Logic.LegacyCosts
public import TopologyByExample.Forcing.Logic.CubeLaws

/-!
# Checked evidence for some common topology questions

The underlying proof names remain usable independently of the index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.Forcing
open MembershipModel.Topology AxiomSystem

namespace TopologyByExample.Foundations

register_requirements CubeSplitting.formula from [CubeSplitting.proof]
register_requirements CountableCubes.formula from [CountableCubes.proof]
register_requirements CantorSeqCompact.formula from [CantorSeqCompact.proof]
register_replay CantorSeqCompact.formula via zf_implies_zermelo
register_replay CountableCubes.formula via withCollection_implies_zermelo
register_requirements CantorSequential.formula from
  [sequential_of_choice, zfc_drop_sequential, independent_sequential, legacyZFC_sequential_needs]
register_replay CantorSequential.formula via zfc_drop_implies_choice
register_requirements CantorTight.formula from [legacyZFC_tight_needs]
register_requirements CantorFrechet.formula from [legacyZFC_frechet_needs]
register_requirements choiceFunctions from
  [zfc_drop_choice, legacyZFC_choice, legacyZFC_choice_needs]
register_requirements continuousImage.formula from [continuousImage.proof]
register_requirements preimageInclusion.formula from [preimageInclusion.proof]
register_requirements Pullback.point.formula from [Pullback.point.proof]

end TopologyByExample.Foundations
