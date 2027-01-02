/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.NameGraph
public import TopologyByExample.Forcing.Logic.ForcingRules
public import TopologyByExample.Forcing.Logic.Axioms

/-!
# Recursive equality on well-founded names

Well-foundedness of the child relation gives uniqueness of the
usual forcing recursion. Extensionality uses only closure under
children. The two hypotheses are independent in this interface.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace NameGraph

variable {P : ForcingOrder.{u}} {G : NameGraph.{u,v} P}
  {p q : P.Condition} {x y z : G.Node}

/-- A child occurs on an edge with some label. -/
def Child (G : NameGraph P) (a x : G.Node) : Prop := ∃ s, G.edge x a s

/-- Recognize the value of a recursive definition by its two unfolding clauses.
Accessibility of the left name suffices. -/
theorem equal_recursion {R : P.Condition → G.Node → G.Node → Prop}
    (h : ∀ p x y, R p x y ↔ G.Matches R p x y ∧ G.Matches (fun q b a => R q a b) p y x)
    (hx : Acc G.Child x) : G.Equal p x y ↔ R p x y := by
  induction hx generalizing p y with
  | intro x _ ih =>
    rw [equal_iff, h]
    constructor
    · rintro ⟨h₁, h₂⟩
      constructor
      · intro a s ha q hq hs
        obtain ⟨r, hr, b, t, hb, ht, he⟩ := h₁ a s ha q hq hs
        exact ⟨r, hr, b, t, hb, ht, (ih a ⟨s, ha⟩).mp he⟩
      intro b t hb q hq ht
      obtain ⟨r, hr, a, s, ha, hs, he⟩ := h₂ b t hb q hq ht
      exact ⟨r, hr, a, s, ha, hs, (ih a ⟨s, ha⟩).mp he.symm⟩
    rintro ⟨h₁, h₂⟩
    constructor
    · intro a s ha q hq hs
      obtain ⟨r, hr, b, t, hb, ht, he⟩ := h₁ a s ha q hq hs
      exact ⟨r, hr, b, t, hb, ht, (ih a ⟨s, ha⟩).mpr he⟩
    intro b t hb q hq ht
    obtain ⟨r, hr, a, s, ha, hs, he⟩ := h₂ b t hb q hq ht
    exact ⟨r, hr, a, s, ha, hs, ((ih a ⟨s, ha⟩).mpr he).symm⟩

/-- Any nonempty hereditary domain of a graph forces Extensionality. -/
theorem Hereditary.extensionality {H : G.Node → Prop} (hd : G.Hereditary H)
    (h : ∃ x, H x) (p : P.Condition) : (G.restrict h).Forces p zfcExtensionality := by
  intro ρ
  refine NameModel.force_all.mpr fun x => NameModel.force_all.mpr fun y =>
    NameModel.force_imp.mpr fun q _ he => ?_
  apply equal_of_members hd x.property y.property
  intro r hr a ha
  exact NameModel.force_iff.mp (NameModel.force_all.mp he ⟨a, ha⟩) r hr

end NameGraph

end TopologyByExample.Forcing
