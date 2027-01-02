/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SymmetryLemma

/-!
# Building a supported name from a predicate on admitted entries

To build a name, give a small family bounding the child names and
a predicate stable under a large set of relabellings. If the predicate
is persistent, the resulting active entries are exactly the prescribed
ones. A listing need not respect the symmetries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace ForcingOrder

namespace Symmetries

variable {P : ForcingOrder.{u}} {K : P.Symmetries} {g k : P.Aut} {x y z : P.Name}

/-- A small family covering the possible children. -/
def Bounded (K : P.Symmetries) (R : K.Name → P.Condition → Prop) : Prop :=
  ∃ (I : Type u) (f : I → K.Name), ∀ a p, R a p → ∃ i, f i = a

/-- Invariance of the predicate under enough automorphisms. -/
def Stable (K : P.Symmetries) (R : K.Name → P.Condition → Prop) : Prop :=
  K.large fun g => ∀ hg : K.group g, ∀ a p, R (K.rename hg a) (g.act p) ↔ R a p

theorem rename_fixed (hg : K.group g) {a : K.Name} (h : g.move a.val = a.val) :
    K.rename hg a = a := Subtype.ext h

theorem make_name {R : K.Name → P.Condition → Prop} (hb : K.Bounded R) (hs : K.Stable R) :
    ∃ a : K.Name, ∀ x p, P.edge a.val x.val p ↔ R x p := by
  obtain ⟨I, f, hf⟩ := hb
  let Q := fun y p => ∃ hy : K.HS y, R ⟨y, hy⟩ p
  let a := P.generate (fun i => (f i).val) Q
  have ha (y p) : P.edge a y p ↔ Q y p := by
    refine (edge_generate _ _ _ _).trans ⟨And.right, fun h => ⟨?_, h⟩⟩
    obtain ⟨hy, hr⟩ := h
    obtain ⟨i, hi⟩ := hf ⟨y, hy⟩ p hr
    exact ⟨i, congrArg (fun x : K.Name => x.val) hi⟩
  have hsup : K.Supported a := by
    apply K.upward hs
    intro g hg he
    apply g.name_eq
    intro y p
    rw [ha, ha]
    constructor
    · rintro ⟨hy, hr⟩
      have h' : K.HS y := g.inv_move y ▸ hy.move (K.inverse hg)
      exact ⟨h', (he hg ⟨y, h'⟩ p).mp hr⟩
    rintro ⟨hy, hr⟩
    exact ⟨hy.move hg, (he hg ⟨y, hy⟩ p).mpr hr⟩
  have hhs : K.HS a := .intro _ hsup fun y ⟨p, he⟩ => ((ha y p).mp he).elim fun hy _ => hy
  refine ⟨⟨a, hhs⟩, fun x p => (ha x.val p).trans ?_⟩
  exact ⟨fun ⟨_, hr⟩ => hr, fun hr => ⟨x.property, hr⟩⟩

theorem make_active {R : K.Name → P.Condition → Prop} (hb : K.Bounded R) (hs : K.Stable R)
    (hm : ∀ {x p q}, R x p → P.le q p → R x q) :
    ∃ a : K.Name, ∀ p x, K.entries.active p x a ↔ R x p := by
  obtain ⟨a, ha⟩ := make_name hb hs
  exact ⟨a, fun p x => ⟨fun ⟨q, he, hq⟩ => hm ((ha x q).mp he) hq,
    fun h => ⟨p, (ha x p).mpr h, P.refl p⟩⟩⟩

/-- A small family of admitted names listing all immediate children. -/
noncomputable def children (a : K.Name) : (P.listing a.val).Index → K.Name :=
  fun i => ⟨(P.listing a.val).child i, a.property.child ⟨_, (P.listing a.val).entry i⟩⟩

theorem child_iff (a x : K.Name) :
    K.entries.Child x a ↔ ∃ i, children a i = x := by
  refine (NameModel.child_fromGraph _ _ _ _).trans (((P.listing a.val).children x.val).trans ?_)
  exact exists_congr fun i => ⟨fun he => Subtype.ext he, congrArg (fun y : K.Name => y.val)⟩

theorem child_index (a : K.Name) (i : (P.listing a.val).Index) :
    K.entries.Child (children a i) a :=
  (child_iff a _).mpr ⟨i, rfl⟩

theorem bounded_by_children {R : K.Name → P.Condition → Prop} (a : K.Name)
    (h : ∀ x p, R x p → K.entries.Child x a) : K.Bounded R :=
  ⟨_, children a, fun x p hx => (child_iff a x).mp (h x p hx)⟩

end Symmetries

end ForcingOrder

end TopologyByExample.Forcing
