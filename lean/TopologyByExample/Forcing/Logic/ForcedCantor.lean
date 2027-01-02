/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingTheorem
public import TopologyByExample.Forcing.Logic.ChoiceHierarchy

/-!
# Cantor space at a condition

The core Cantor cube arguments are reused by soundness. The
equivalences apply to forced negative answers as well as forced
positive ones, with no decision hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}

open AxiomSystem MembershipModel.Topology

variable (h : S.ForcesTheory p zermeloWithoutFoundation.theory)

include h

theorem ForcesTheory.cube_splitting : S.Forces p CubeSplitting.formula :=
  h.sound CubeSplitting.proof

theorem ForcesTheory.countable_cubes : S.Forces p CountableCubes.formula :=
  h.sound CountableCubes.proof

theorem ForcesTheory.cantor_seqCompact : S.Forces p CantorSeqCompact.formula :=
  h.sound CantorSeqCompact.proof

theorem ForcesTheory.cantor_tight :
    S.Forces p CantorTight.formula ↔ S.Forces p countableRealChoice :=
  h.equivalent CantorTight.equivalence

theorem ForcesTheory.cantor_frechet :
    S.Forces p CantorFrechet.formula ↔ S.Forces p countableRealChoice :=
  h.equivalent CantorFrechet.equivalence

theorem ForcesTheory.cantor_sequential (hc : S.Forces p countableRealChoice) :
    S.Forces p CantorSequential.formula :=
  (h.sound CantorSequential.of_choice).mp hc

end NameModel

end TopologyByExample.Forcing
