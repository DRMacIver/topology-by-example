/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.High
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.Logic.ChoiceStatements
public import TopologyByExample.Forcing.Model.Countable

/-!
# Dependent choice without a well-ordering of all sets

Use countable conditions on ω₁ × ω₁ and countable supports in the ground.
The family of rows belongs to the symmetric extension and has no well-order.
Every countable sequence of members of any one of its sets in the full
extension belongs to the symmetric extension. In particular it satisfies DC.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Symmetric.Closed

/-- Countable partial functions from ω₁ × ω₁ to two. -/
abbrev forcing (M : Set ZFSet.{u}) [TransitiveModel M] :=
  addOmega1Poset M (aleph1In M) aleph1In_mem

/-- Specialising the general matrix construction at ω recovers the
ordinary countably closed poset definitionally. -/
theorem forcing_eq (M : Set ZFSet.{u}) [TransitiveModel M] :
    forcing M = High.forcing (.omega M) := rfl

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (forcing M.carrier) G)

/-- Bundle DC for use by the topology API. -/
abbrev model : CTMOf DependentChoiceIn := High.model (.omega M.carrier) hG

theorem no_choice : ¬ ChoiceIn (model M hG).carrier :=
  High.no_choice (.omega M.carrier) hG

/-- The same transitive model satisfies the two first-order theories. -/
theorem models : AxiomSystem.zfDC.TrueIn (model M hG).carrier ∧
    AxiomSystem.zfNotChoice.TrueIn (model M hG).carrier :=
  ⟨(AxiomSystem.zfDC_iff _).mpr (model M hG).holds,
    (AxiomSystem.zfNotChoice.trueIn_iff TransitiveZF.nonempty).mpr
      ((TransitiveZF.models_zfNotChoice_iff _).mpr (no_choice M hG))⟩

/-- Every real in the symmetric extension already belongs to the ground. -/
theorem same_reals :
    powersetIn (model M hG).carrier ZFSet.omega = powersetIn M.carrier ZFSet.omega := by
  exact High.powerset_eq (.omega M.carrier) hG omega_mem (hasInjectionIn_refl omega_mem)

theorem exists_model :
    ∃ N : CTMOf.{u} DependentChoiceIn, M.carrier ⊆ N.carrier ∧ ¬ ChoiceIn N.carrier ∧
      powersetIn N.carrier ZFSet.omega = powersetIn M.carrier ZFSet.omega := by
  obtain ⟨G, h, _⟩ := exists_generic_of_countable M.countable (forcing M.carrier)
    (forcing M.carrier).one_mem_P
  exact ⟨model M h, (High.sequences (.omega M.carrier) h).subset, no_choice M h, same_reals M h⟩

end Symmetric.Closed

/-- Both formulations of full Choice are independent even over ZF + DC. -/
theorem independent_choice_of_dc :
    AxiomSystem.zfDC.Independent zfcChoice ∧ AxiomSystem.zfDC.Independent choiceFunctions := by
  obtain ⟨M⟩ := exists_ctm.{0}
  obtain ⟨N, _, hn, _⟩ := Symmetric.Closed.exists_model M
  have hM := (AxiomSystem.zfDC_iff M.carrier).mpr TransitiveModel.dependentChoice
  have hN := (AxiomSystem.zfDC_iff N.carrier).mpr N.holds
  exact ⟨ChoiceIn.statement.independent hM TransitiveModel.choice hN hn,
    ChoiceFunctionsIn.statement.independent hM TransitiveModel.choice.functions hN
      (fun h ↦ hn h.wellOrder)⟩

end TopologyByExample.Forcing
