/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Relabel

/-!
# The symmetry lemma on atoms

An automorphism transports every bisimulation and its matching
edges. In particular the two atomic forcing values are equivariant.
The proof uses no induction on rank.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace ForcingOrder

variable {P : ForcingOrder.{u}}

namespace Aut

variable (g : P.Aut)

theorem transport_eq {p : P.Condition} {x y : P.Name} (h : P.nameGraph.Equal p x y) :
    P.nameGraph.Equal (g.act p) (g.move x) (g.move y) := by
  let R := fun p x y => ∃ q a b, p = g.act q ∧ x = g.move a ∧ y = g.move b ∧
    P.nameGraph.Equal q a b
  refine ⟨R, ?_, p, x, y, rfl, rfl, rfl, h⟩
  constructor
  · rintro _ r _ _ ⟨p, a, b, rfl, rfl, rfl, he⟩ hr
    obtain ⟨q, rfl⟩ := g.onto r
    exact ⟨q, a, b, rfl, rfl, rfl, he.mono ((g.le _ _).mp hr)⟩
  · rintro _ _ _ ⟨p, a, b, rfl, rfl, rfl, he⟩
    exact ⟨p, b, a, rfl, rfl, rfl, he.symm⟩
  rintro _ _ _ ⟨p, a, b, rfl, rfl, rfl, he⟩ c t hc q hq ht
  obtain ⟨c, rfl⟩ := g.move_onto c
  obtain ⟨t, rfl⟩ := g.onto t
  obtain ⟨q, rfl⟩ := g.onto q
  obtain ⟨r, hr, d, s, hd, hs, heq⟩ := he.step c t ((g.edge _ _ _).mp hc)
    q ((g.le _ _).mp hq) ((g.le _ _).mp ht)
  exact ⟨_, (g.le _ _).mpr hr, _, _, (g.edge _ _ _).mpr hd, (g.le _ _).mpr hs,
    r, c, d, rfl, rfl, rfl, heq⟩

theorem equal (p : P.Condition) (x y : P.Name) :
    P.nameGraph.Equal (g.act p) (g.move x) (g.move y) ↔ P.nameGraph.Equal p x y := by
  refine ⟨fun h => ?_, g.transport_eq⟩
  have e := g.inv.transport_eq h
  rwa [inv_act, inv_move, inv_move] at e

theorem member (p : P.Condition) (x y : P.Name) :
    P.nameGraph.Member (g.act p) (g.move x) (g.move y) ↔ P.nameGraph.Member p x y := by
  constructor
  · intro h q hq
    obtain ⟨r, hr, a, s, ha, hs, he⟩ := h _ ((g.le _ _).mpr hq)
    obtain ⟨r, rfl⟩ := g.onto r
    obtain ⟨a, rfl⟩ := g.move_onto a
    obtain ⟨s, rfl⟩ := g.onto s
    exact ⟨r, (g.le _ _).mp hr, a, s, (g.edge _ _ _).mp ha, (g.le _ _).mp hs,
      (g.equal _ _ _).mp he⟩
  intro h q hq
  obtain ⟨q, rfl⟩ := g.onto q
  obtain ⟨r, hr, a, s, ha, hs, he⟩ := h q ((g.le _ _).mp hq)
  exact ⟨g.act r, (g.le _ _).mpr hr, g.move a, g.act s, (g.edge _ _ _).mpr ha,
    (g.le _ _).mpr hs, g.transport_eq he⟩

end Aut

end ForcingOrder

end TopologyByExample.Forcing
