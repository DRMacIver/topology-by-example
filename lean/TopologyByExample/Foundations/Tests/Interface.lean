/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Foundations

/-!
# Public entry point and theory budget for Cantor space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.Forcing
open MembershipModel.Topology

example : Provable AxiomSystem.zermeloWithoutFoundation.theory
    CantorSeqCompact.formula := by
  apply AxiomSystem.prove_zermelo
  intro M _ _ _ _ _ w hw
  exact (CantorSeqCompact.holds M).mpr ((onCantor_iff hw _).mpr (Cube.cantor_seqCompact hw))
