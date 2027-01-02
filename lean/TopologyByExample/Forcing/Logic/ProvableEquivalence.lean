/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Completeness
public import TopologyByExample.Forcing.Logic.SentenceRules

/-!
# Interpreting provably equivalent sentences

A proof of equivalence transfers truth in each model and independence
over the theory. Both results apply to arbitrary closed formulas.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open ZFFormula AxiomSystem

variable {T : ZFFormula → Prop} {p q : ZFFormula}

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

end TopologyByExample.Forcing
