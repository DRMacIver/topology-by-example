/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.TheoryMaps
public import TopologyByExample.Forcing.Logic.CantorChoice
public import TopologyByExample.Forcing.Logic.CubeLaws

/-!
# Changing the choice assumptions for Cantor space

The equivalences proved in the weak theory can be replayed in any
stronger background. When this background has a model without countable
choice for sets of reals, adjoining that principle adds a genuinely
necessary hypothesis for tightness and the Fréchet–Urysohn property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open ZFFormula

variable {T : ZFFormula → Prop} {p q r : ZFFormula}


open AxiomSystem MembershipModel.Topology

namespace Provable

theorem models_iff {M : MembershipModel.{u}} (h : Provable T (p.iff q)) (hm : M.Models T)
    (hp : p.IsSentence := by rfl) (hq : q.IsSentence := by rfl) :
    M.Holds p ↔ M.Holds q := (M.holds_equiv p q hp hq).mp (hm.sound h)

theorem independent_iff {S : AxiomSystem} (h : Provable S.theory (p.iff q))
    (hp : p.IsSentence := by rfl) (hq : q.IsSentence := by rfl) :
    S.Independent p ↔ S.Independent q := by
  rw [independent_iff_models hp, independent_iff_models hq]
  refine and_congr (exists_congr fun M => and_congr_right fun _ =>
    and_congr_right fun hm => h.models_iff hm hp hq) ?_
  exact exists_congr fun M => and_congr_right fun _ =>
    and_congr_right fun hm => not_congr (h.models_iff hm hp hq)

end Provable

namespace AxiomSystem

variable {S : AxiomSystem}

theorem Implies.cantor (h : S.Implies zermeloWithoutFoundation) :
    Provable S.theory CantorSeqCompact.formula ∧
    Provable S.theory (CantorTight.formula.iff countableRealChoice) ∧
    Provable S.theory (CantorFrechet.formula.iff countableRealChoice) :=
  ⟨h.replay CantorSeqCompact.proof, h.replay CantorTight.equivalence,
    h.replay CantorFrechet.equivalence⟩

theorem Implies.cantor_needs {M : MembershipModel.{u}} (h : S.Implies zermeloWithoutFoundation)
    (hm : M.Models S.theory) (hn : ¬ M.Holds countableRealChoice) :
    (S.add .realChoice).Needs CantorTight.formula .realChoice ∧
      (S.add .realChoice).Needs CantorFrechet.formula .realChoice := by
  obtain ⟨_, ht, hf⟩ := h.cantor
  exact ⟨needs_of_countermodel (add_proves ht.backward rfl) hm (mt (ht.models_iff hm).mp hn),
    needs_of_countermodel (add_proves hf.backward rfl) hm (mt (hf.models_iff hm).mp hn)⟩

theorem Implies.cantor_independent (h : S.Implies zermeloWithoutFoundation)
    (hi : S.Independent countableRealChoice) :
    S.Independent CantorTight.formula ∧ S.Independent CantorFrechet.formula := by
  obtain ⟨_, ht, hf⟩ := h.cantor
  exact ⟨ht.independent_iff.mpr hi, hf.independent_iff.mpr hi⟩

end AxiomSystem

end TopologyByExample.Forcing
