/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.GraphRecursion
public import TopologyByExample.Forcing.Forces.Atomic

/-!
# The graph of ground names

The graph uses exactly the labelled pairs of the ground names.
Its bisimulation and membership relations agree with the existing
rank recursion. Equality is a congruence even in the absence of
countability or a generic filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveZF M] (P : ForcingPoset M)

/-- The order of actual conditions. -/
abbrev order : ForcingOrder where
  Condition := {p // p ∈ P.P}
  nonempty := ⟨⟨P.one, P.one_mem_P⟩⟩
  le p q := P.Le p.val q.val
  refl p := .refl p.property
  trans h k := Le.trans h k

/-- All raw names with edges labelled by actual conditions. -/
abbrev graph : NameGraph P.order where
  Node := ZFSet.{u}
  edge x a s := ZFSet.pair a s.val ∈ x

theorem accessible (x : ZFSet.{u}) : Acc P.graph.Child x := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind o ih =>
    constructor
    rintro a ⟨s, ha⟩
    subst o
    exact ih _ (rank_lt_of_mem_dom (mem_dom.mpr ⟨s.val, ha⟩)) a rfl

private theorem equation (p : P.order.Condition) (x y : ZFSet.{u}) :
    ForcesEq P p.val x y ↔
      P.graph.Matches (fun q a b ↦ ForcesEq P q.val a b) p x y ∧
      P.graph.Matches (fun q b a ↦ ForcesEq P q.val a b) p y x := by
  rw [forcesEq_iff]
  constructor
  · rintro ⟨_, h₁, h₂⟩
    constructor
    · intro a s ha q hq hs
      obtain ⟨r, hr, hrq, b, t, hb, ht, hrt, he⟩ :=
        h₁ a s.val ha s.property q.val q.property hq hs
      exact ⟨⟨r, hr⟩, hrq, b, ⟨t, ht⟩, hb, hrt, he⟩
    intro b t hb q hq ht
    obtain ⟨r, hr, hrq, a, s, ha, hs, hrs, he⟩ :=
      h₂ b t.val hb t.property q.val q.property hq ht
    exact ⟨⟨r, hr⟩, hrq, a, ⟨s, hs⟩, ha, hrs, he⟩
  rintro ⟨h₁, h₂⟩
  refine ⟨p.property, ?_, ?_⟩
  · intro a s ha hs q hq hqp hqs
    obtain ⟨r, hr, b, t, hb, ht, he⟩ := h₁ a ⟨s, hs⟩ ha ⟨q, hq⟩ hqp hqs
    exact ⟨r.val, r.property, hr, b, t.val, hb, t.property, ht, he⟩
  intro b t hb ht q hq hqp hqt
  obtain ⟨r, hr, a, s, ha, hs, he⟩ := h₂ b ⟨t, ht⟩ hb ⟨q, hq⟩ hqp hqt
  exact ⟨r.val, r.property, hr, a, s.val, ha, s.property, hs, he⟩

theorem graph_equal (p : P.order.Condition) (x y : ZFSet.{u}) :
    P.graph.Equal p x y ↔ ForcesEq P p.val x y :=
  NameGraph.equal_recursion (P.equation) (P.accessible x)

theorem graph_member (p : P.order.Condition) (x y : ZFSet.{u}) :
    P.graph.Member p x y ↔ ForcesMem P p.val x y := by
  constructor
  · intro h
    refine ⟨p.property, fun q hq hqp ↦ ?_⟩
    obtain ⟨r, hr, a, t, ha, ht, he⟩ := h ⟨q, hq⟩ hqp
    exact ⟨r.val, r.property, hr, a, t.val, ha, t.property, ht, (P.graph_equal r x a).mp he⟩
  intro h q hqp
  obtain ⟨r, hr, hrq, a, t, ha, ht, hrt, he⟩ := h.2 q.val q.property hqp
  exact ⟨⟨r, hr⟩, hrq, a, ⟨t, ht⟩, ha, hrt, (P.graph_equal ⟨r, hr⟩ x a).mpr he⟩

end ForcingPoset

end TopologyByExample.Forcing
