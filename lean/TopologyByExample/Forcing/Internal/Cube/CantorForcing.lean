/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.CantorFormula
public import TopologyByExample.Forcing.Forces.Deduction
public import TopologyByExample.Forcing.Logic.ForcedJ
public import TopologyByExample.Forcing.Logic.MultipleChoiceLaw
public import TopologyByExample.Forcing.Internal.ParacompactFormula
public import TopologyByExample.Forcing.Internal.SeparationFormula

/-!
# Cantor space at arbitrary forcing conditions

The same theorems apply to the ordinary and symmetric domains.
They depend on no countability assumption on the ground. Even the
negative equivalences concern the actual forcing relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open InternalCube AxiomSystem

namespace IsNameDomain

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {H : ZFSet.{u} → Prop} (D : IsNameDomain P H)
  {p : ZFSet.{u}}

theorem cantor_compact (hp : p ∈ P.P) :
    D.Forces p CantorCompact.statement :=
  D.force_zermelo hp MembershipModel.Topology.CantorCompact.proof

theorem cantor_seqCompact (hp : p ∈ P.P) :
    D.Forces p CantorSeqCompact.statement :=
  D.force_zermelo hp MembershipModel.Topology.CantorSeqCompact.proof

theorem cantor_tight_iff (hp : p ∈ P.P) :
    D.Forces p CantorTight.statement ↔ D.Forces p RealChoiceIn.statement :=
  D.forcing_congr hp zf_implies_zermelo MembershipModel.Topology.CantorTight.equivalence

theorem cantor_not_tight_iff (hp : p ∈ P.P) :
    D.Forces p CantorTight.statement.not ↔ D.Forces p RealChoiceIn.statement.not :=
  D.forcing_congr_not hp zf_implies_zermelo MembershipModel.Topology.CantorTight.equivalence

theorem cantor_frechet_iff (hp : p ∈ P.P) :
    D.Forces p CantorFrechet.statement ↔ D.Forces p RealChoiceIn.statement :=
  D.forcing_congr hp zf_implies_zermelo MembershipModel.Topology.CantorFrechet.equivalence

theorem cantor_not_frechet_iff (hp : p ∈ P.P) :
    D.Forces p CantorFrechet.statement.not ↔ D.Forces p RealChoiceIn.statement.not :=
  D.forcing_congr_not hp zf_implies_zermelo MembershipModel.Topology.CantorFrechet.equivalence

variable {D}

theorem Forces.realChoice_of_J (h : D.Forces p Internal.J.statement) :
    D.Forces p RealChoiceIn.statement :=
  h.map zf_implies_zermelo MembershipModel.Topology.J.implies_realChoice

theorem Forces.not_J (h : D.Forces p RealChoiceIn.statement.not) :
    D.Forces p Internal.J.statement.not :=
  h.contra zf_implies_zermelo MembershipModel.Topology.J.implies_realChoice

theorem Forces.choiceFunctions_of_Hp (h : D.Forces p Internal.Hp.statement) :
    D.Forces p ChoiceFunctionsIn.statement :=
  h.map (AxiomSystem.Extends.implies (fun _ ↦ id)) MembershipModel.Topology.Hp.implies_choice

theorem Forces.not_Hp_of_not_choice (h : D.Forces p ChoiceFunctionsIn.statement.not) :
    D.Forces p Internal.Hp.statement.not :=
  h.contra (AxiomSystem.Extends.implies (fun _ ↦ id)) MembershipModel.Topology.Hp.implies_choice

theorem Forces.not_Hp (h : D.Forces p RealChoiceIn.statement.not) :
    D.Forces p Internal.Hp.statement.not :=
  h.contra zf_implies_zermelo MembershipModel.Topology.Hp.implies_realChoice

theorem Forces.not_J_Hp (h : D.Forces p RealChoiceIn.statement.not) :
    D.Forces p (Internal.J.statement.not.and Internal.Hp.statement.not) :=
  h.not_J.and h.not_Hp

/-- One forced choice principle discharges four separate topological goals. -/
theorem Forces.cantor (h : D.Forces p RealChoiceIn.statement) :
    D.Forces p (CantorSeqCompact.statement.and (CantorSequential.statement.and
      (CantorTight.statement.and CantorFrechet.statement))) :=
  (D.cantor_seqCompact h.mem).and
    ((h.map (t := CantorSequential.statement) zf_implies_zermelo
      MembershipModel.Topology.CantorSequential.of_choice).and
        (((D.cantor_tight_iff h.mem).mpr h).and ((D.cantor_frechet_iff h.mem).mpr h)))

theorem Forces.cantor_negative (h : D.Forces p RealChoiceIn.statement.not) :
    D.Forces p (CantorTight.statement.not.and CantorFrechet.statement.not) :=
  ((D.cantor_not_tight_iff h.mem).mpr h).and ((D.cantor_not_frechet_iff h.mem).mpr h)

end IsNameDomain

end TopologyByExample.Forcing
