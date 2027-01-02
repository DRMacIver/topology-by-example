/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.ForcedRows
public import TopologyByExample.Forcing.Internal.RegularityProfile

/-!
# Varying Choice and Foundation over a fixed ground model

For any countable transitive ground model of ZFC and either answer to
each axiom, we get the indicated topology and choice profile. Keep DC.
When dropping Choice, change the value of Hp to false and keep the
other thirteen values. All comparisons hold in a single structure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open Internal TransitiveModel

/-- Keep DC and settle both Choice and Foundation. -/
def AxiomSystem.withSigns (choice foundation : Bool) : AxiomSystem :=
  (dcAndChoice choice).deciding zfcFoundation rfl foundation

theorem MembershipModel.models_withSigns (N : MembershipModel.{u}) (c r : Bool) :
    N.Models (AxiomSystem.withSigns c r).theory ↔
      N.Models (AxiomSystem.regularity r).theory ∧ N.Holds dependentChoice ∧
        (N.Holds choiceFunctions ↔ c = true) := by
  refine (N.models_deciding (.dcAndChoice c) (φ := zfcFoundation) rfl r).trans ?_
  rw [N.models_dcAndChoice, N.models_regularity]
  exact ⟨fun ⟨⟨h, k⟩, f⟩ ↦ ⟨⟨h, f⟩, k⟩, fun ⟨⟨h, f⟩, k⟩ ↦ ⟨⟨h, k⟩, f⟩⟩

namespace Internal.Comparison

/-- Use the original answers when retaining Choice. -/
def result (M : CTM.{u}) : Bool → Principle → Prop
  | true => fun c ↦ c.holds M.carrier
  | false => predicted M.carrier

theorem result_iff (M : CTM.{u}) (c : Bool) {k : Principle} (hk : k ≠ .Hp) :
    result M c k ↔ k.holds M.carrier := by
  cases c
  · cases k <;> first | exact Iff.rfl | exact (hk rfl).elim
  · exact Iff.rfl

/-- Read the whole output of the two model constructions. -/
theorem realize (M : CTM.{u}) (c r : Bool) :
    ∃ N : MembershipModel.{u + 1}, N.Models (AxiomSystem.withSigns c r).theory ∧
      N.Holds countableChoice ∧ N.Holds countableRealChoice ∧ N.Holds countableUnions ∧
      ∀ k : Principle, k.read N ↔ result M c k := by
  obtain ⟨W, inst, hd, hc, he⟩ : ∃ W : Set ZFSet.{u}, ∃ _ : TransitiveZF W,
      DependentChoiceIn W ∧ (ChoiceIn W ↔ c = true) ∧
      ∀ k : Principle, k.holds W ↔ result M c k := by
    cases c
    · obtain ⟨W, _, hc, h⟩ := exists_extension M
      exact ⟨W.carrier, inferInstance, W.holds, iff_of_false hc (by decide), h.reading⟩
    exact ⟨M.carrier, inferInstance, TransitiveModel.dependentChoice,
      iff_of_true TransitiveModel.choice rfl, fun _ ↦ Iff.rfl⟩
  obtain ⟨N, hn, h, ht⟩ := TransitiveZF.with_topology W r
  exact ⟨N, (N.models_withSigns c r).mpr ⟨hn, h.dc.mpr hd, h.choice.trans hc⟩,
    h.cc.mpr hd.countableChoice, h.reals.mpr hd.countableChoice.reals,
    h.unions.mpr hd.countableChoice.unions, fun k ↦ (ht k).trans (he k)⟩

theorem realize_row (M : CTM.{u}) (c r : Bool) (l : Row)
    (h : ∀ t ∈ l, t.matchesAt (result M c)) :
    ∃ N : MembershipModel.{u + 1}, N.Models (l.assuming (AxiomSystem.withSigns c r)).theory := by
  obtain ⟨N, hn, _, _, _, he⟩ := realize M c r
  refine ⟨N, (l.models _ _).mpr ⟨hn, fun t ht ↦ ?_⟩⟩
  cases t with
  | yes k => exact (he k).mpr (h _ ht)
  | no k => exact (not_congr (he k)).mpr (h _ ht)

/-- Two ordinary forcing constructions are enough for all four combinations. -/
theorem independent {k : Principle} (hk : k ≠ .Hp) {M W : CTM.{u}}
    (hm : k.holds M.carrier) (hw : ¬ k.holds W.carrier) (c r : Bool) :
    (AxiomSystem.withSigns c r).Independent k.formula := by
  obtain ⟨A, ha, _, _, _, he⟩ := realize M c r
  obtain ⟨B, hb, _, _, _, hf⟩ := realize W c r
  exact AxiomSystem.independent_of_models ha
    ((k.meaning A).mpr ((he k).mpr ((result_iff M c hk).mpr hm))) hb
    (fun h ↦ hw ((result_iff W c hk).mp ((hf k).mp ((k.meaning B).mp h))))

end Internal.Comparison

end TopologyByExample.Forcing
