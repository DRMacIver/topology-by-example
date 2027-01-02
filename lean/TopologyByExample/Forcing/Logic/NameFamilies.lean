/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.LabelledTrees

/-!
# Small families of names

Small refers to the universe of the condition type. A name has a
small listing of immediate entries. A small family of labelled
names can itself be made into a name, including families obtained
by restricting the possible labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace ForcingOrder

variable {P : ForcingOrder.{u}}

/-- A small presentation of a set of labelled entries. -/
structure Listing (P : ForcingOrder.{u}) (x : P.Name) where
  /-- Small index type. -/
  Index : Type u
  /-- Immediate name at each position. -/
  child : Index → P.Name
  /-- Corresponding label. -/
  label : Index → P.Condition
  /-- The presentation lists exactly the edges of x. -/
  spec : ∀ a p, P.edge x a p ↔ ∃ i, child i = a ∧ label i = p

/-- Every name has a small listing. -/
theorem has_listing (P : ForcingOrder.{u}) (x : P.Name) : Nonempty (P.Listing x) := by
  induction x using Quotient.inductionOn with
  | _ r =>
    cases r with
    | node I f s => exact ⟨⟨I, fun i => (f i).toName, s, fun _ _ => Iff.rfl⟩⟩

/-- Choose a listing in the metatheory. -/
noncomputable def listing (P : ForcingOrder.{u}) (x : P.Name) : P.Listing x :=
  Classical.choice (P.has_listing x)

theorem Listing.entry {x : P.Name} (l : P.Listing x) (i : l.Index) :
    P.edge x (l.child i) (l.label i) :=
  (l.spec _ _).mpr ⟨i, rfl, rfl⟩

theorem Listing.children {x : P.Name} (l : P.Listing x) (a : P.Name) :
    P.nameGraph.Child a x ↔ ∃ i, l.child i = a := by
  constructor
  · rintro ⟨p, hp⟩
    obtain ⟨i, hi, _⟩ := (l.spec a p).mp hp
    exact ⟨i, hi⟩
  rintro ⟨i, rfl⟩
  exact ⟨_, l.entry i⟩

variable {I : Type u}

/-- Form the set of the indicated labelled entries. -/
noncomputable def assemble (P : ForcingOrder.{u}) (f : I → P.Name)
    (s : I → P.Condition) : P.Name :=
  (Tree.node I (fun i => Classical.choose (Quotient.exists_rep (f i))) s).toName

theorem edge_assemble (f : I → P.Name) (s : I → P.Condition) (a : P.Name) (p : P.Condition) :
    P.edge (P.assemble f s) a p ↔ ∃ i, f i = a ∧ s i = p := by
  refine exists_congr fun i => and_congr ?_ Iff.rfl
  exact iff_of_eq (congrArg (· = a) (Classical.choose_spec (Quotient.exists_rep (f i))))

/-- Allow a prescribed set of labels on entries drawn from a small family. -/
noncomputable def generate (P : ForcingOrder.{u}) (f : I → P.Name)
    (R : P.Name → P.Condition → Prop) : P.Name :=
  P.assemble (fun i : {t : I × P.Condition // R (f t.1) t.2} => f i.val.1) (fun i => i.val.2)

theorem edge_generate (f : I → P.Name) (R : P.Name → P.Condition → Prop)
    (a : P.Name) (p : P.Condition) :
    P.edge (P.generate f R) a p ↔ (∃ i, f i = a) ∧ R a p := by
  rw [generate, edge_assemble]
  constructor
  · rintro ⟨⟨⟨i, q⟩, hr⟩, he, ht⟩
    change f i = a at he
    change q = p at ht
    subst a p
    exact ⟨⟨i, rfl⟩, hr⟩
  rintro ⟨⟨i, rfl⟩, hr⟩
  exact ⟨⟨(i, p), hr⟩, rfl, rfl⟩

/-- The family of permanent entries. This works without a top condition. -/
noncomputable def family (P : ForcingOrder.{u}) (f : I → P.Name) : P.Name :=
  P.generate f (fun _ _ => True)

theorem edge_family (f : I → P.Name) (a : P.Name) (p : P.Condition) :
    P.edge (P.family f) a p ↔ ∃ i, f i = a :=
  (edge_generate f _ a p).trans ⟨And.left, fun h => ⟨h, trivial⟩⟩

/-- A name with no entries. -/
noncomputable def empty (P : ForcingOrder.{u}) : P.Name :=
  P.family (fun x : PEmpty.{u + 1} => x.elim)

theorem no_edge_empty (a : P.Name) (p : P.Condition) : ¬ P.edge P.empty a p := by
  intro h
  obtain ⟨i, _⟩ := (edge_family _ _ _).mp h
  exact i.elim

end ForcingOrder

end TopologyByExample.Forcing
