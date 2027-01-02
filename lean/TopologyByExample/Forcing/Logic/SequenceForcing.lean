/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingCubes
public import TopologyByExample.Forcing.Logic.ForcedCantor

/-!
# A single strengthening for a subsequence and its limit

Unfold sequential compactness once and the user can work
directly with names for the sequence, a cofinal index set and
a limit. The witnesses and all their properties are brought to
one condition.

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

open MembershipModel.Topology

variable {w X τ : S.Name}

/-- The forcing form of sequential compactness with simultaneous witnesses. -/
theorem seqCompact_iff :
    SeqCompact.forcing S p w X τ ↔
      ∀ q, P.le q p → ∀ f, Maps.forcing S q w X f →
        P.DenseBelow q (fun r => ∃ A y, MembershipModel.Included.forcing S r A w ∧
          Cofinal.forcing S r w A ∧ S.mem r y X ∧ Along.forcing S r w τ f A y) := by
  constructor
  · intro h q hq f hf
    refine (h f q hq hf).bind fun r _ ha => ?_
    obtain ⟨A, hw, hc, hd⟩ := ha
    exact hd.map fun s hs ⟨y, hy, he⟩ => ⟨A, y, hw.mono hs, hc.mono hs, hy, he⟩
  intro h f q hq hf
  apply (h q hq f hf).map
  rintro r _ ⟨A, y, hw, hc, hy, he⟩
  exact ⟨A, hw, hc, fun s hs => ⟨s, P.refl s, y, hy.mono hs, he.mono hs⟩⟩

/-- The forcing goal for Cantor space is discharged by the ordinary model proof. -/
theorem ForcesTheory.cantor_view
    (h : S.ForcesTheory p AxiomSystem.zermeloWithoutFoundation.theory) :
    CantorSeqCompact.forcing S p :=
  (CantorSeqCompact.forced S p).mp h.cantor_seqCompact

end NameModel

end TopologyByExample.Forcing
