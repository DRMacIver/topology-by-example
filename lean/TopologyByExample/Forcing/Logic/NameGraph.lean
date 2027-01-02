/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Bisimulation

/-!
# Forcing on a graph of names

Every labelled graph gives a first-order forcing interpretation.
A predicate cuts down the quantifier domain. Atomic forcing still
takes account of the whole graph, so heredity is a separate hypothesis
when it is needed, for instance to prove Extensionality.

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

/-- A back-and-forth criterion for forced equality, with no recursion hypothesis. -/
theorem equal_iff : G.Equal p x y ↔ G.Matches G.Equal p x y ∧ G.Matches G.Equal p y x := by
  refine ⟨fun h => ⟨h.step, h.symm.step⟩, fun h => ?_⟩
  refine ⟨fun p x y => G.Matches G.Equal p x y ∧ G.Matches G.Equal p y x, ?_, h⟩
  constructor
  · exact fun h hq =>
      ⟨fun a s ha r hr => h.1 a s ha r (P.trans hr hq),
        fun a s ha r hr => h.2 a s ha r (P.trans hr hq)⟩
  · exact fun h => h.symm
  intro p x y h a s ha q hq hs
  obtain ⟨r, hr, b, t, hb, ht, he⟩ := h.1 a s ha q hq hs
  exact ⟨r, hr, b, t, hb, ht, he.step, he.symm.step⟩

/-- The named element occurs on an active edge up to forced equality. -/
def Appears (G : NameGraph P) (p : P.Condition) (x y : G.Node) : Prop :=
  ∃ a t, G.edge y a t ∧ P.le p t ∧ G.Equal p x a

/-- Atomic forcing of membership. -/
def Member (G : NameGraph P) (p : P.Condition) (x y : G.Node) : Prop :=
  P.DenseBelow p (fun q => G.Appears q x y)

theorem regular_member (G : NameGraph P) (x y : G.Node) :
    P.Regular (fun p => G.Member p x y) :=
  P.regular_dense (fun p => G.Appears p x y)

theorem member_of_edge {s : P.Condition} (h : G.edge y x s) (hs : P.le p s) :
    G.Member p x y :=
  fun q hq => ⟨q, P.refl q, x, s, h, P.trans hq hs, .refl _ _⟩

theorem Member.congr {a b : G.Node} (h : G.Member p x a)
    (hx : G.Equal p x y) (ha : G.Equal p a b) : G.Member p y b := by
  intro q hq
  obtain ⟨r, hr, c, s, hc, hs, he⟩ := h q hq
  have hrp := P.trans hr hq
  obtain ⟨u, hu, d, t, hd, ht, hcd⟩ := ha.step c s hc r hrp hs
  exact ⟨u, P.trans hu hr, d, t, hd, ht,
    (hx.symm.mono (P.trans hu hrp)).trans ((he.mono hu).trans hcd)⟩

/-- Restrict the domain of quantification while retaining both atomic relations. -/
def restrict (G : NameGraph P) {H : G.Node → Prop} (h : ∃ x, H x) : NameModel P where
  Name := {x // H x}
  nonempty := h.elim fun x hx => ⟨⟨x, hx⟩⟩
  eq p x y := G.Equal p x.val y.val
  mem p x y := G.Member p x.val y.val
  regular_eq x y := G.regular_equal x.val y.val
  regular_mem x y := G.regular_member x.val y.val
  eq_refl _ _ := .refl _ _
  eq_symm := Equal.symm
  eq_trans := Equal.trans
  subst_mem hx ha h := Member.congr h hx ha

/-- Closing the domain under children is enough for internal Extensionality. -/
def Hereditary (G : NameGraph P) (H : G.Node → Prop) : Prop :=
  ∀ {x a s}, H x → G.edge x a s → H a

theorem equal_of_members {H : G.Node → Prop} (hd : G.Hereditary H) (hx : H x) (hy : H y)
    (h : ∀ q, P.le q p → ∀ a, H a → (G.Member q a x ↔ G.Member q a y)) :
    G.Equal p x y := by
  apply equal_iff.mpr
  constructor
  · intro a s ha q hq hs
    exact (h q hq a (hd hx ha)).mp (member_of_edge ha hs) q (P.refl q)
  intro a s ha q hq hs
  exact (h q hq a (hd hy ha)).mpr (member_of_edge ha hs) q (P.refl q)

end NameGraph

end TopologyByExample.Forcing
