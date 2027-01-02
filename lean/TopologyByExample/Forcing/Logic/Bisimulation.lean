/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Conditions

/-!
# Atomic equality via bisimulation

A name is a node of a directed graph with edges labelled by
conditions. The greatest bisimulation defines forcing equality even
without a rank function. For well-founded names it agrees with the
usual recursively defined relation. The graph itself need not
satisfy any axioms of set theory.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

/-- A directed graph whose edges are labelled by forcing conditions. -/
structure NameGraph (P : ForcingOrder.{u}) where
  /-- Names, possibly before restricting the quantifier domain. -/
  Node : Type v
  /-- `edge x a s` means that x contains the pair of the name a and condition s. -/
  edge : Node → Node → P.Condition → Prop

namespace NameGraph

variable {P : ForcingOrder.{u}} {G : NameGraph.{u,v} P}
  {p q : P.Condition} {x y z : G.Node}

/-- Every active edge at x can be matched after further strengthening. -/
def Matches (G : NameGraph P) (R : P.Condition → G.Node → G.Node → Prop)
    (p : P.Condition) (x y : G.Node) : Prop :=
  ∀ a s, G.edge x a s → ∀ q, P.le q p → P.le q s →
    ∃ r, P.le r q ∧ ∃ b t, G.edge y b t ∧ P.le r t ∧ R r a b

/-- A symmetric persistent relation with the extension property in both directions. -/
structure Bisimulation (G : NameGraph P) (R : P.Condition → G.Node → G.Node → Prop) :
    Prop where
  /-- The relation persists at stronger conditions. -/
  mono : ∀ {p q x y}, R p x y → P.le q p → R q x y
  /-- The relation is symmetric. -/
  symm : ∀ {p x y}, R p x y → R p y x
  /-- Edges can be matched densely. -/
  step : ∀ {p x y}, R p x y → G.Matches R p x y

/-- Two names are forced equal when some bisimulation relates them. -/
def Equal (G : NameGraph P) (p : P.Condition) (x y : G.Node) : Prop :=
  ∃ R, G.Bisimulation R ∧ R p x y

theorem Equal.mono (h : G.Equal p x y) (hq : P.le q p) : G.Equal q x y := by
  obtain ⟨R, hr, he⟩ := h
  exact ⟨R, hr, hr.mono he hq⟩

theorem Equal.symm (h : G.Equal p x y) : G.Equal p y x := by
  obtain ⟨R, hr, he⟩ := h
  exact ⟨R, hr, hr.symm he⟩

theorem Equal.step (h : G.Equal p x y) : G.Matches G.Equal p x y := by
  obtain ⟨R, hr, he⟩ := h
  intro a s ha q hq hs
  obtain ⟨r, h, b, t, hb, ht, he⟩ := hr.step he a s ha q hq hs
  exact ⟨r, h, b, t, hb, ht, R, hr, he⟩

theorem bisimulation (G : NameGraph P) : G.Bisimulation G.Equal :=
  ⟨Equal.mono, Equal.symm, Equal.step⟩

theorem Equal.refl (p : P.Condition) (x : G.Node) : G.Equal p x x := by
  refine ⟨fun _ => Eq, ⟨fun h _ => h, Eq.symm, ?_⟩, rfl⟩
  rintro _ x _ rfl a s ha q _ hs
  exact ⟨q, P.refl q, a, s, ha, hs, rfl⟩

theorem Equal.trans (h : G.Equal p x y) (k : G.Equal p y z) : G.Equal p x z := by
  refine ⟨fun p x z => ∃ y, G.Equal p x y ∧ G.Equal p y z, ?_, y, h, k⟩
  constructor
  · exact fun ⟨y, h, k⟩ hq => ⟨y, h.mono hq, k.mono hq⟩
  · exact fun ⟨y, h, k⟩ => ⟨y, k.symm, h.symm⟩
  rintro p x z ⟨y, h, k⟩ a s ha q hq hs
  obtain ⟨r, hr, b, t, hb, ht, hab⟩ := h.step a s ha q hq hs
  obtain ⟨u, hu, c, v, hc, hv, hbc⟩ := k.step b t hb r (P.trans hr hq) ht
  exact ⟨u, P.trans hu hr, c, v, hc, hv, b, hab.mono hu, hbc⟩

theorem regular_equal (G : NameGraph P) (x y : G.Node) :
    P.Regular (fun p => G.Equal p x y) := by
  refine ⟨Equal.mono, fun {p} h => ⟨fun p x y => P.DenseBelow p (fun q => G.Equal q x y),
    ?_, h⟩⟩
  constructor
  · exact fun h hq => h.mono hq
  · exact fun h => h.map (fun _ _ he => he.symm)
  intro p x y hd a s ha q hq hs
  obtain ⟨r, hr, he⟩ := hd q hq
  obtain ⟨u, hu, b, t, hb, ht, hc⟩ := he.step a s ha r (P.refl r) (P.trans hr hs)
  exact ⟨u, P.trans hu hr, b, t, hb, ht, fun v hv => ⟨v, P.refl v, hc.mono hv⟩⟩

end NameGraph

end TopologyByExample.Forcing
