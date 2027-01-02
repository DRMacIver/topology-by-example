/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Presentation

/-!
# When a forcing order forces Foundation

Well-founded generation of the names is sufficient. A minimal
element is obtained after strengthening, by following active
children of the original candidate. This proof uses no other
forced axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

namespace Presentation

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P} {A : S.Presentation}
  {p q r : P.Condition} {x y z a b : S.Name}

/-- Refine until the set has a member disjoint from it. -/
theorem minimal_member (hw : Acc A.Child x) (hx : S.mem p x a) :
    ∃ q, P.le q p ∧ ∃ y, S.mem q y a ∧
      ∀ r, P.le r q → ∀ z, S.mem r z a → ¬ S.mem r z y := by
  induction hw generalizing p with
  | intro x _ ih =>
    by_cases h : ∃ q, P.le q p ∧ ∃ z, S.mem q z a ∧ S.mem q z x
    · obtain ⟨q, hq, z, hz, hzx⟩ := h
      obtain ⟨r, hr, u, hu, he⟩ := A.represent hzx
      obtain ⟨s, hs, y, hy⟩ := ih u hu.child ((hz.mono hr).left he)
      exact ⟨s, P.trans hs (P.trans hr hq), y, hy⟩
    exact ⟨p, P.refl p, x, hx, fun q hq z hz hzx => h ⟨q, hq, z, hz, hzx⟩⟩

theorem foundation (h : WellFounded A.Child) (p : P.Condition) :
    S.Forces p zfcFoundation := by
  intro ρ
  refine force_all.mpr fun a => force_imp.mpr fun q _ hn => (force_bex _).mpr ?_
  intro r hr
  obtain ⟨s, hs, x, hx⟩ := hn r hr
  obtain ⟨t, ht, y, hy, he⟩ := minimal_member (h.apply x) (a := a) (p := s) hx
  refine ⟨t, P.trans ht hs, y, hy, fun u hu hmem => ?_⟩
  obtain ⟨v, hv, z, hz, hyz⟩ := hmem u (P.refl u)
  exact he v (P.trans hv hu) z hz hyz

/-- A well-founded graph yields Foundation on every hereditary domain. -/
theorem foundation_of_graph {G : NameGraph P} {H : G.Node → Prop} (hd : G.Hereditary H)
    (h : ∃ x, H x) (hw : WellFounded G.Child) (p : P.Condition) :
    (G.restrict h).Forces p zfcFoundation :=
  foundation (A := fromGraph hd h)
    (WellFounded.intro fun x => acc_fromGraph hd h x (hw.apply x.val)) p

end Presentation

end NameModel

end TopologyByExample.Forcing
