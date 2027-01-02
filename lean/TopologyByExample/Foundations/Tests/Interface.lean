/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Foundations

/-!
# Public entry point, ZF presentations and the theory budget for Cantor space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.Forcing
open MembershipModel.Topology
open AxiomSystem

-- Check the actual axiom lists as well as replay in both directions.
example : zf.uses .replacement ∧ ¬ zf.uses .collection := ⟨trivial, id⟩
example : zfWithCollection.uses .collection ∧ ¬ zfWithCollection.uses .replacement :=
  ⟨trivial, id⟩

example {φ : ZFFormula} : Provable zf.theory φ ↔ Provable zfWithCollection.theory φ :=
  ⟨zf_equivalence.1.replay, zf_equivalence.2.replay⟩

example {φ : ZFFormula} :
    Provable zfc.theory φ ↔ Provable (zfWithCollection.add .choice).theory φ :=
  ⟨(zf_equivalence.1.add .choice).replay, (zf_equivalence.2.add .choice).replay⟩

example : (zf.drop .foundation).uses .replacement ∧ ¬ (zf.drop .foundation).uses .collection :=
  ⟨⟨by decide, trivial⟩, fun h => h.2⟩

example : (zf.drop .powerset).uses .replacement ∧ ¬ (zf.drop .powerset).uses .collection :=
  ⟨⟨by decide, trivial⟩, fun h => h.2⟩

example : Provable AxiomSystem.zermeloWithoutFoundation.theory
    CantorSeqCompact.formula := by
  apply AxiomSystem.prove_zermelo
  intro M _ _ _ _ _ w hw
  exact (CantorSeqCompact.holds M).mpr ((onCantor_iff hw _).mpr (Cube.cantor_seqCompact hw))
