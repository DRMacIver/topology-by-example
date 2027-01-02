/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.ChoiceLayers
public import TopologyByExample.Forcing.Logic.ChoiceCosts
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Dependence on countable choice for sets of reals

Keep the countable union theorem and deny both full and countable
choice. For either sign of Foundation, sequential compactness of
Cantor space is provable. Tightness and Fréchet–Urysohn are each
independent and adding countable choice for sets of reals decides both.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace InternalCube

open AxiomSystem

/-- Keep Collection, the countable union theorem and the failure of countable choice. -/
def background (r : Bool) : AxiomSystem :=
  ((regularityNotChoice r).add .countableUnions).assuming (.not countableChoice) rfl

theorem background_implies (r : Bool) : (background r).Implies zermeloWithoutFoundation := by
  apply implies_of_models
  intro M hm
  have h := ((M.models_assuming _ _).mp hm).1
  have h' := ((M.models_add _ _).mp h).1
  exact (regularity_implies_zermelo r).models ((M.models_assuming _ _).mp h').1

/-- The hypotheses here hold in the same theory for all three sentences. -/
theorem cantor_costs (r : Bool) :
    Provable (background r).theory MembershipModel.Topology.CantorSeqCompact.formula ∧
    (background r).Independent MembershipModel.Topology.CantorTight.formula ∧
    (background r).Independent MembershipModel.Topology.CantorFrechet.formula ∧
    ((background r).add .realChoice).Needs MembershipModel.Topology.CantorTight.formula
      .realChoice ∧
    ((background r).add .realChoice).Needs MembershipModel.Topology.CantorFrechet.formula
      .realChoice := by
  have h := background_implies r
  have hi : (background r).Independent countableRealChoice :=
    (layers_regularityNotChoice.{0} r).independent_real
  obtain ⟨ht, hf⟩ := h.cantor_independent hi
  obtain ⟨M, _, hm, hn⟩ :=
    ((independent_iff_models (p := countableRealChoice) rfl).mp hi).2
  exact ⟨h.cantor.1, ht, hf, h.cantor_needs hm hn⟩

assert_standard_axioms cantor_costs

end InternalCube

end TopologyByExample.Forcing
