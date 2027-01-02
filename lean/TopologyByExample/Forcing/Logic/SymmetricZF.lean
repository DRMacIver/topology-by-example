/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SymmetricBounds
public import TopologyByExample.Forcing.Logic.CheckNames
public import TopologyByExample.Forcing.Logic.ForcedTheory
public import TopologyByExample.Forcing.Logic.Decisions

/-!
# Set theory in every symmetric name construction

Every condition forces ZF in the domain of hereditarily
symmetric names. The underlying order and group may have any
size in their common universe. The proof is independent of the
existence of a generic filter for the whole domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace ForcingOrder

namespace Symmetries

variable {P : ForcingOrder.{u}} {K : P.Symmetries} {g k : P.Aut} {x y z : P.Name}

open MembershipModel

theorem _root_.TopologyByExample.Forcing.MembershipModel.Full.zf
    {V : MembershipModel.{u + 1}} [Full V] (hw : WellFounded V.mem) :
    V.Models AxiomSystem.zf.theory := by
  obtain ⟨h, hc⟩ := (V.models_add _ _).mp (Full.models_withChoice V)
  exact models_zf_iff.mpr ⟨(V.models_add _ _).mpr
    ⟨((V.models_add _ _).mp h).1, hc⟩, foundation_of_wf hw⟩

variable (K : P.Symmetries)

theorem wellFounded : WellFounded K.entries.Child :=
  WellFounded.intro fun x => NameModel.acc_fromGraph K.hereditary K.inhabited x
    (P.names_wf.apply x.val)

theorem extensional (p : P.Condition) : K.model.Forces p zfcExtensionality :=
  NameGraph.Hereditary.extensionality K.hereditary K.inhabited p

theorem infinity (p : P.Condition) : K.model.Forces p zfcInfinity :=
  (K.ground (V := iterative.{u}) Trees.wf).infinity
    (Full.zf (V := iterative.{u}) Trees.wf _ (.inl ⟨.omegaInfinity, trivial, rfl⟩)) p

theorem closed : K.entries.Closed where
  extensional := K.extensional
  pairs := K.pairs
  unions := K.unions
  cuts := K.cuts
  subsets := K.subsets
  infinity p := NameModel.Presentation.inductive_of_omega (K.infinity p)

theorem forces_zf (p : P.Condition) : K.model.ForcesTheory p AxiomSystem.zf.theory :=
  K.closed.zf K.witnesses K.wellFounded p

/-- One can extract a model for any particular forced sentence without
requiring a filter generic for this entire universe of names. -/
theorem countable_model {p : P.Condition} {φ : ZFFormula} (hc : φ.IsSentence)
    (h : K.model.Forces p φ) :
    ∃ M : MembershipModel.{0}, M.Enumerated ∧ M.Models AxiomSystem.zf.theory ∧ M.Holds φ :=
  (K.forces_zf p).witness hc h

end Symmetries

end ForcingOrder

end TopologyByExample.Forcing
