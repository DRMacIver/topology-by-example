/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Automorphisms

/-!
# The action on sets of entries

Relabelling commutes with composition. To show that a name
is fixed, it suffices to transport the defining predicate on
its immediate entries.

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

theorem edge (x a : P.Name) (p : P.Condition) :
    P.edge (g.move x) (g.move a) (g.act p) ↔ P.edge x a p := by
  induction x using Quotient.inductionOn with
  | _ t =>
    cases t with
    | node I f s =>
      change (∃ i, g.move (f i).toName = g.move a ∧ g.act (s i) = g.act p) ↔
        ∃ i, (f i).toName = a ∧ s i = p
      exact exists_congr fun _ => and_congr ⟨g.move_inj, congrArg g.move⟩
        ⟨g.inj, congrArg g.act⟩

theorem name_eq {x y : P.Name}
    (h : ∀ a p, P.edge y (g.move a) (g.act p) ↔ P.edge x a p) : g.move x = y := by
  apply name_ext
  intro a p
  obtain ⟨a, rfl⟩ := g.move_onto a
  obtain ⟨p, rfl⟩ := g.onto p
  exact (g.edge _ _ _).trans (h a p).symm

theorem move_identity (x : P.Name) : (identity P).move x = x := by
  induction x using Quotient.inductionOn with
  | _ t =>
    induction t with
    | node I f s ih =>
      apply Quotient.sound
      change ((identity P).relabel _).Same _
      rw [relabel, Tree.Same]
      exact ⟨fun i => ⟨i, rfl, Quotient.exact (ih i)⟩, fun i => ⟨i, rfl, Quotient.exact (ih i)⟩⟩

theorem move_comp (k : P.Aut) (x : P.Name) : (g.comp k).move x = g.move (k.move x) := by
  induction x using Quotient.inductionOn with
  | _ t =>
    induction t with
    | node I f s ih =>
      apply Quotient.sound
      change ((g.comp k).relabel _).Same (g.relabel (k.relabel _))
      rw [relabel, relabel, relabel, Tree.Same]
      exact ⟨fun i => ⟨i, rfl, Quotient.exact (ih i)⟩, fun i => ⟨i, rfl, Quotient.exact (ih i)⟩⟩

theorem move_family {I : Type u} (f : I → P.Name) :
    g.move (P.family f) = P.family (g.move ∘ f) := by
  apply g.name_eq
  intro a p
  rw [edge_family, edge_family]
  exact exists_congr fun _ => ⟨g.move_inj, congrArg g.move⟩

theorem move_empty : g.move P.empty = P.empty :=
  g.name_eq fun _ _ => iff_of_false (no_edge_empty _ _) (no_edge_empty _ _)

theorem child (a x : P.Name) :
    P.nameGraph.Child (g.move a) (g.move x) ↔ P.nameGraph.Child a x := by
  constructor
  · rintro ⟨s, hs⟩
    obtain ⟨s, rfl⟩ := g.onto s
    exact ⟨s, (g.edge x a s).mp hs⟩
  exact fun ⟨s, hs⟩ => ⟨_, (g.edge x a s).mpr hs⟩

end Aut

end ForcingOrder

end TopologyByExample.Forcing
