/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.LegacyChange
public import TopologyByExample.Forcing.Logic.CantorIndependence
public import TopologyByExample.Forcing.Logic.CohenRow

/-!
# A countermodel to the old ordinal test for Choice

Every ZF counterexample to a switch-invariant sentence gives one for
ZF with Foundation removed and the original Choice sentence added. This applies
simultaneously to all fourteen topology questions and five choice
questions. It also applies to sequentiality in Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula


open MembershipModel MembershipModel.Topology AxiomSystem Internal

/-- The symmetric Cohen example retains Collection as well as Replacement
after the change of membership. -/
theorem legacy_countermodel_withCollection :
    ∃ N : MembershipModel.{0}, N.Enumerated ∧
      N.Models ((legacyZFC.drop .foundation).add .collection).theory ∧
      ¬ N.Holds zfcFoundation ∧ N.AtomSurjections ∧ N.Holds zfcChoice ∧
      ¬ N.Holds choiceFunctions ∧ ¬ N.OrdinalChoice ∧ CantorProfile N false ∧
      ¬ J N ∧ ¬ Hp N := by
  obtain ⟨M, he, hm, h⟩ := CantorProfile.zf_model false
  obtain ⟨N, hn, hf, ha, hs, count, keep⟩ := hm.atomCopy
  have hw := hs.axioms.withCollection hm.reduct
  have hz := withCollection_implies_zermelo.models hw
  have ac : ¬ N.Holds choiceFunctions :=
    fun e => Bool.noConfusion (h.choice.mp (hs.axioms.choice.mp e))
  have hc : CantorProfile N false := CantorProfile.of_signs hz
    (fun e => Bool.noConfusion e) fun k => h.sequential.mp
      ((CantorSequential.holds M).mp ((keep _ SwitchInvariant.cantorSequential).mp k))
  have strict : ¬ N.OrdinalChoice := by
    intro k
    exact ac ((N.holds_imp _ _).mp (hz.sound (OrdinalChoice.choice.proof.over _))
      ((OrdinalChoice.holds N).mpr k))
  exact ⟨N, count he, (N.models_add _ _).mpr ⟨hn, ((N.models_add _ _).mp hw).2⟩,
    hf, ha, ha.legacy, ac, strict, hc, hc.not_j hz, hc.no_hp hz⟩

/-- The original surjection axiom holds, while ordinary choice functions,
J and Hp all fail. -/
theorem legacy_countermodel :
    ∃ N : MembershipModel.{0}, N.Enumerated ∧ N.Models (legacyZFC.drop .foundation).theory ∧
      ¬ N.Holds zfcFoundation ∧ N.AtomSurjections ∧ N.Holds zfcChoice ∧
      ¬ N.Holds choiceFunctions ∧ ¬ N.OrdinalChoice ∧ CantorProfile N false ∧
      ¬ J N ∧ ¬ Hp N := by
  obtain ⟨N, he, hn, rest⟩ := legacy_countermodel_withCollection
  exact ⟨N, he, ((N.models_add _ _).mp hn).1, rest⟩

namespace SwitchInvariant

variable {p : ZFFormula}

/-- A proof of an invariant sentence using the original Choice sentence
with Foundation omitted can be replayed in ZF. -/
theorem recoverLegacy (h : SwitchInvariant.{0} p)
    (hp : Provable (legacyZFC.drop .foundation).theory p) : Provable zf.theory p := by
  apply AxiomSystem.prove
  intro M hm
  obtain ⟨N, hn, _, _, _, _, keep⟩ := hm.atomCopy
  exact (keep _ h).mp (hn.sound hp)

theorem independentLegacy (h : SwitchInvariant.{0} p) (hp : zf.Independent p) :
    (legacyZFC.drop .foundation).Independent p :=
  ⟨fun d => hp.1 (h.recoverLegacy d), fun d => hp.2 (h.neg.recoverLegacy d)⟩

/-- A need for Foundation caused by the way Choice is stated. -/
theorem needsLegacy (h : SwitchInvariant.{0} p) (hp : Provable legacyZFC.theory p)
    (hn : ¬ Provable zf.theory p) :
    legacyZFC.Needs p .foundation ∧ legacyZFC.Needs p .legacyOrdinalChoice := by
  refine ⟨⟨hp, fun d => hn (h.recoverLegacy d)⟩, hp, fun d => hn (d.mono ?_)⟩
  rintro φ (⟨a, ⟨hne, ha⟩, e⟩ | e)
  · exact .inl ⟨a, ha.resolve_left hne, e⟩
  exact e.elim

end SwitchInvariant

end TopologyByExample.Forcing
