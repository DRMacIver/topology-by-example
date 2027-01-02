/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Foundations.Automation
import TopologyByExample.Forcing.Logic.LawTests

/-!
# Reporting alternative proofs without inferring minimality

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.Forcing
open MembershipModel.Topology MembershipModel.Examples
open TopologyByExample.Foundations

register_requirements EmptyExists.formula from [bySeparation.proof, byInfinity.proof]
/--
info: TopologyByExample.Forcing.MembershipModel.Examples.bySeparation.proof
  Provable (AxiomSystem.named bySeparation.assumptions).theory bySeparation.formula
---
info: sufficient named axioms [SetAxiom.separation]
---
info: TopologyByExample.Forcing.MembershipModel.Examples.byInfinity.proof
  Provable (AxiomSystem.named byInfinity.assumptions).theory byInfinity.formula
---
info: sufficient named axioms [SetAxiom.infinity]
-/
#guard_msgs (whitespace := lax) in
#requirements EmptyExists.formula

/--
info: TopologyByExample.Forcing.MembershipModel.Topology.CantorSeqCompact.proof
  Provable AxiomSystem.zermeloWithoutFoundation.theory CantorSeqCompact.formula
---
info: TopologyByExample.Forcing.AxiomSystem.zf_implies_zermelo
  AxiomSystem.zf.Implies AxiomSystem.zermeloWithoutFoundation
-/
#guard_msgs (whitespace := lax) in
#requirements CantorSeqCompact.formula

/-- info: unknown (no registered evidence) -/
#guard_msgs in
#requirements hasPoint.formula

/-- error: the evidence is for hasPoint.formula, but the index key is EmptyExists.formula -/
#guard_msgs (whitespace := lax) in
register_requirements EmptyExists.formula from [hasPoint.proof]

example : continuousImage.assumptions =
    [.extensionality, .powerset, .pairing, .union, .separation] := rfl

example : Provable AxiomSystem.zermeloWithoutFoundation.theory continuousImage.formula :=
  continuousImage.proof.over _

example : Provable AxiomSystem.zf.theory continuousImage.formula :=
  AxiomSystem.zf_implies_zermelo.replay (continuousImage.proof.over _)
