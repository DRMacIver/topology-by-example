/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.NameFamilies

/-!
# Transporting names by order automorphisms

An automorphism acts on the labels and recursively on the
children. Literal equality of names forgets order and multiplicity,
so the action is independent of any choice of indexing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace ForcingOrder

variable {P : ForcingOrder.{u}}

/-- An invertible transformation of conditions preserving and reflecting order. -/
structure Aut (P : ForcingOrder.{u}) where
  /-- Forward action. -/
  act : P.Condition → P.Condition
  /-- Inverse action. -/
  back : P.Condition → P.Condition
  /-- The inverse undoes the action. -/
  left : ∀ p, back (act p) = p
  /-- The action undoes the inverse. -/
  right : ∀ p, act (back p) = p
  /-- Comparison is unchanged. -/
  le : ∀ q p, P.le (act q) (act p) ↔ P.le q p

namespace Aut

variable (g k : P.Aut)

theorem ext {g k : P.Aut} (h : ∀ p, g.act p = k.act p) : g = k := by
  have he : g.back = k.back := by
    funext p
    calc
      g.back p = g.back (k.act (k.back p)) := congrArg g.back (k.right p).symm
      _ = k.back p := by rw [← h, g.left]
  have hf := funext h
  cases g
  cases k
  cases hf
  cases he
  rfl

/-- Identity transformation. -/
def identity (P : ForcingOrder.{u}) : P.Aut :=
  ⟨id, id, fun _ => rfl, fun _ => rfl, fun _ _ => Iff.rfl⟩

/-- Composition, applying k before g. -/
def comp : P.Aut where
  act p := g.act (k.act p)
  back p := k.back (g.back p)
  left p := by rw [g.left, k.left]
  right p := by rw [k.right, g.right]
  le p q := (g.le _ _).trans (k.le p q)

/-- Inverse transformation. -/
def inv : P.Aut where
  act := g.back
  back := g.act
  left := g.right
  right := g.left
  le q p := (g.le _ _).symm.trans (by rw [g.right, g.right])

theorem inj {p q : P.Condition} (h : g.act p = g.act q) : p = q :=
  (g.left p).symm.trans ((congrArg g.back h).trans (g.left q))

theorem onto (p : P.Condition) : ∃ q, g.act q = p :=
  ⟨g.back p, g.right p⟩

theorem comp_act (p) : (g.comp k).act p = g.act (k.act p) := rfl

theorem inv_act (p) : g.inv.act (g.act p) = p := g.left p

theorem act_inv (p) : g.act (g.inv.act p) = p := g.right p

/-- Relabel every edge of a tree. -/
def relabel : P.Tree → P.Tree
  | .node I f s => .node I (fun i => relabel (f i)) (g.act ∘ s)

theorem same {x y : P.Tree} (h : x.Same y) : (g.relabel x).Same (g.relabel y) := by
  induction x generalizing y with
  | node I f s ih =>
    cases y with
    | node J l t =>
      rw [Tree.Same] at h
      rw [relabel, relabel, Tree.Same]
      constructor
      · intro i
        obtain ⟨j, he, hj⟩ := h.1 i
        exact ⟨j, congrArg g.act he, ih i hj⟩
      intro j
      obtain ⟨i, he, hi⟩ := h.2 j
      exact ⟨i, congrArg g.act he, ih i hi⟩

/-- The induced permutation of names. -/
def move (x : P.Name) : P.Name :=
  Quotient.lift (fun t : P.Tree => (g.relabel t).toName)
    (fun _ _ h => Quotient.sound (g.same h)) x

theorem move_node {I : Type u} (f : I → P.Tree) (s : I → P.Condition) :
    g.move (Tree.node I f s).toName =
      (Tree.node I (fun i => g.relabel (f i)) (g.act ∘ s)).toName := rfl

theorem inv_move (x : P.Name) : g.inv.move (g.move x) = x := by
  induction x using Quotient.inductionOn with
  | _ t =>
    induction t with
    | node I f s ih =>
      apply Quotient.sound
      change (g.inv.relabel (g.relabel _)).Same _
      rw [relabel, relabel, Tree.Same]
      exact ⟨fun i => ⟨i, g.left _, Quotient.exact (ih i)⟩,
        fun i => ⟨i, g.left _, Quotient.exact (ih i)⟩⟩

theorem move_inv (x : P.Name) : g.move (g.inv.move x) = x := g.inv.inv_move x

theorem move_inj {x y : P.Name} (h : g.move x = g.move y) : x = y :=
  (g.inv_move x).symm.trans ((congrArg g.inv.move h).trans (g.inv_move y))

theorem move_onto (y : P.Name) : ∃ x, g.move x = y := ⟨_, g.move_inv y⟩

end Aut

end ForcingOrder

end TopologyByExample.Forcing
