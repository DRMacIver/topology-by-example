/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Choice
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Choice functions and well-orderability in transitive ZF models

The local meaning of choice functions is checked against the existing
transitive interface. The well-ordering theorem itself comes from the
arbitrary-model proof in `ChoicePresentations`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- Every family of nonempty sets in the model admits a choice function there. -/
def ChoiceFunctionsIn (M : Set ZFSet.{u}) : Prop :=
  ∀ A ∈ M, (∀ x ∈ A, ∃ y, y ∈ x) →
    ∃ f ∈ M, ∃ B ∈ M, ZFSet.IsFunc A B f ∧ ∀ x ∈ A, apply f x ∈ x

variable {M : Set ZFSet.{u}} [TransitiveZF M]

theorem satisfies_choiceFunctions_iff : Satisfies M choiceFunctions ↔ ChoiceFunctionsIn M := by
  unfold Satisfies choiceFunctions
  rw [realize_all]
  refine forall_congr' fun A ↦ imp_congr_right fun hA ↦ ?_
  rw [realize_imp, realize_ball_of_transitive trans (by exact hA)]
  apply imp_congr
  · refine forall_congr' fun x ↦ imp_congr_right fun hx ↦ ?_
    exact ⟨fun ⟨y, _, h⟩ ↦ ⟨y, h⟩, fun ⟨y, h⟩ ↦ ⟨y, trans (trans hA hx) h, h⟩⟩
  refine exists_congr fun f ↦ and_congr_right fun hf ↦ exists_congr fun B ↦
    and_congr_right fun hb ↦ ?_
  rw [realize_and, realize_isFunc trans (by exact hA) (by exact hb) (by exact hf)]
  refine and_congr_right fun hfn ↦ ?_
  rw [realize_ball_of_transitive trans (by exact hA)]
  refine forall_congr' fun x ↦ imp_congr_right fun hx ↦ ?_
  rw [realize_bex_of_transitive trans (by exact trans hA hx)]
  constructor
  · rintro ⟨y, hy, h⟩
    rw [show bex 3 (isPair 2 1 0) = edge 3 1 0 from rfl, realize_edge (by exact hf)] at h
    have he : apply f x = y := apply_eq_of_mem (isFunction_of_isFunc hfn) h
    exact he.symm ▸ hy
  intro h
  refine ⟨_, h, ?_⟩
  rw [show bex 3 (isPair 2 1 0) = edge 3 1 0 from rfl, realize_edge (by exact hf)]
  exact pair_apply_mem_of_isFunc hfn hx

/-- The model proof of equivalence applies because this class satisfies ZF. -/
theorem satisfies_choiceFunctions_iff_zfcChoice :
    Satisfies M choiceFunctions ↔ Satisfies M zfcChoice := by
  rw [← MembershipModel.holds_ofClass (φ := choiceFunctions) TransitiveZF.nonempty rfl,
    ← MembershipModel.holds_ofClass (φ := zfcChoice) TransitiveZF.nonempty rfl]
  exact (TransitiveZF.models M).choice_iff.symm

theorem choiceFunctions_iff_choice : ChoiceFunctionsIn M ↔ ChoiceIn M :=
  satisfies_choiceFunctions_iff.symm.trans
    (satisfies_choiceFunctions_iff_zfcChoice.trans (satisfies_zfcChoice_iff TransitiveZF.trans))

theorem ChoiceIn.functions (h : ChoiceIn M) : ChoiceFunctionsIn M :=
  choiceFunctions_iff_choice.mpr h

theorem ChoiceFunctionsIn.wellOrder (h : ChoiceFunctionsIn M) : ChoiceIn M :=
  choiceFunctions_iff_choice.mp h

end TopologyByExample.Forcing
