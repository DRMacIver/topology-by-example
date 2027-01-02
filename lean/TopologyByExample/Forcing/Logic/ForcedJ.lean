/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcedCantor
public import TopologyByExample.Forcing.Logic.ForcingPartitions

/-!
# From J to countable choice for sets of reals at a condition

The same internal proof works in either forcing direction. Neither
direction uses a generic filter.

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

namespace ForcesTheory

variable (h : S.ForcesTheory p zermeloWithoutFoundation.theory)

include h

theorem cantor_compact : S.Forces p CantorCompact.formula := h.sound CantorCompact.proof

theorem cantor_facts : S.Forces p CantorFacts.formula := h.sound CantorFacts.proof

theorem realChoice_of_j (hj : S.Forces p J.formula) :
    S.Forces p countableRealChoice := (h.sound J.implies_realChoice).mp hj

theorem not_j (hn : S.Forces p countableRealChoice.not) :
    S.Forces p J.formula.not := (h.sound J.implies_realChoice).mt hn

end ForcesTheory

end NameModel

end TopologyByExample.Forcing
