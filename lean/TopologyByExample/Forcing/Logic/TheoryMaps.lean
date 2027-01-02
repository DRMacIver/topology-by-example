/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Zermelo
public import TopologyByExample.Forcing.Logic.AxiomSigns
public import TopologyByExample.Forcing.Logic.SentenceRules

/-!
# Transporting proofs between named theories

Literal inclusion of axioms is often too strong. For example, the
presentation of ZF used in the forcing library derives the inductive
Infinity axiom and Collection from different sentences.
These results also replay proofs after adjoining a choice principle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

variable {T : ZFFormula → Prop} {p q r : ZFFormula}


theorem Provable.forward (h : Provable T (p.iff q)) : Provable T (p.imp q) :=
  .mp (.andElimL _ _) h

theorem Provable.backward (h : Provable T (p.iff q)) : Provable T (q.imp p) :=
  .mp (.andElimR _ _) h

namespace AxiomSystem

/-- T proves the axioms of U, including every instance of every schema in U. -/
def Implies (T U : AxiomSystem) : Prop := ∀ φ, U.theory φ → Provable T.theory φ

variable {S U V : AxiomSystem} {a : SetAxiom}

theorem Extends.implies (h : S.Extends U) : S.Implies U :=
  fun φ hφ => .ax (h φ hφ)

theorem Implies.replay (h : S.Implies U) (hp : Provable U.theory p) : Provable S.theory p :=
  hp.cut h

theorem Implies.trans (h : S.Implies U) (k : U.Implies V) : S.Implies V :=
  fun φ hφ => h.replay (k φ hφ)

theorem Implies.models (h : S.Implies U) {M : MembershipModel.{u}} (hm : M.Models S.theory) :
    M.Models U.theory := fun φ hφ => hm.sound (h φ hφ)

theorem implies_of_models (h : ∀ M : MembershipModel.{0},
    M.Models S.theory → M.Models U.theory) : S.Implies U :=
  fun φ hφ => S.prove fun M hm => h M hm φ hφ

theorem Implies.add (h : S.Implies U) (a : SetAxiom) : (S.add a).Implies (U.add a) := by
  apply implies_of_models
  intro M hm
  exact (M.models_add U a).mpr (((M.models_add S a).mp hm).imp_left h.models)

theorem Implies.independent (h : S.Implies U) (hp : S.Independent p) : U.Independent p :=
  ⟨fun k => hp.1 (h.replay k), fun k => hp.2 (h.replay k)⟩

theorem add_sentence (S : AxiomSystem) (ha : a.sentences p) : Provable (S.add a).theory p :=
  .ax (.inl ⟨a, .inl rfl, ha⟩)

theorem add_proves (h : Provable S.theory (q.imp p)) (ha : a.sentences q) :
    Provable (S.add a).theory p :=
  .mp (h.mono (S.add_extends a)) (S.add_sentence ha)

theorem needs_of_countermodel {M : MembershipModel.{u}}
    (h : Provable (S.add a).theory p) (hm : M.Models S.theory) (hn : ¬ M.Holds p) :
    (S.add a).Needs p a := by
  refine ⟨h, fun hp => hn (hm.sound (hp.mono ?_))⟩
  rintro φ (⟨b, ⟨hne, hb⟩, hφ⟩ | hφ)
  · exact .inl ⟨b, hb.resolve_left hne, hφ⟩
  · exact .inr hφ

/-- Replay proofs between full ZF with Collection and full ZF with Replacement. -/
theorem zf_equivalence : zfWithCollection.Implies zf ∧ zf.Implies zfWithCollection :=
  ⟨implies_of_models fun _ => MembershipModel.models_zfWithCollection.mp,
    implies_of_models fun _ => MembershipModel.models_zfWithCollection.mpr⟩

/-- With Foundation omitted, the new default agrees with the Replacement fragment. -/
theorem drop_foundation_equivalence :
    (zf.drop .foundation).Implies zfWithoutFoundation ∧
      zfWithoutFoundation.Implies (zf.drop .foundation) :=
  ⟨implies_of_models fun _ => MembershipModel.models_drop_foundation.mp,
    implies_of_models fun _ => MembershipModel.models_drop_foundation.mpr⟩

/-- Dropping Foundation from the Collection presentation preserves Collection. -/
theorem drop_foundation_withCollection_equivalence :
    (zfWithCollection.drop .foundation).Implies withCollection ∧
      withCollection.Implies (zfWithCollection.drop .foundation) :=
  ⟨implies_of_models fun _ => MembershipModel.models_drop_foundation_withCollection.mp,
    implies_of_models fun _ => MembershipModel.models_drop_foundation_withCollection.mpr⟩

theorem drop_foundation_implies_withCollection :
    (zfWithCollection.drop .foundation).Implies withCollection :=
  drop_foundation_withCollection_equivalence.1

theorem withCollection_implies_drop_foundation :
    withCollection.Implies (zf.drop .foundation) :=
  (zfWithoutFoundation.add_extends .collection).implies.trans drop_foundation_equivalence.2

theorem regularity_true_implies_zf : (regularity true).Implies zf := by
  apply implies_of_models
  intro M h
  obtain ⟨hb, hf⟩ := (M.models_regularity _).mp h
  exact MembershipModel.models_zf_iff.mpr ⟨hb, hf.mpr rfl⟩

theorem zf_implies_withCollection : zf.Implies withCollection :=
  implies_of_models fun _ h => h.reduct

theorem withCollection_implies_zermelo : withCollection.Implies zermeloWithoutFoundation :=
  ((zfWithoutFoundation.add_extends .collection).implies).trans
    zermelo_fragment.extends_system.implies

theorem zf_implies_zermelo : zf.Implies zermeloWithoutFoundation :=
  zf_implies_withCollection.trans withCollection_implies_zermelo

theorem regularity_implies_zermelo (b : Bool) :
    (regularity b).Implies zermeloWithoutFoundation := by
  apply implies_of_models
  intro M hm
  exact withCollection_implies_zermelo.models ((M.models_regularity b).mp hm).1

end AxiomSystem

end TopologyByExample.Forcing
