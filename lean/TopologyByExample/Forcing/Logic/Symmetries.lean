/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.AtomicAction

/-!
# Symmetric names over an arbitrary order

A system specifies a group of automorphisms and a normal filter
of large sets of automorphisms. For a support description, large
means containing the pointwise stabilizer of some support.
The definition only needs upward closure within the group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace ForcingOrder

variable {P : ForcingOrder.{u}}

/-- The group and its normal filter, presented by their predicates. -/
structure Symmetries (P : ForcingOrder.{u}) where
  /-- Admitted automorphisms of the order. -/
  group : P.Aut → Prop
  /-- The identity belongs to the group. -/
  one : group (Aut.identity P)
  /-- Closure under inverse. -/
  inverse : ∀ {g}, group g → group g.inv
  /-- Closure under composition. -/
  product : ∀ {g k}, group g → group k → group (g.comp k)
  /-- Predicates containing an allowed stabilizer. -/
  large : (P.Aut → Prop) → Prop
  /-- The whole group is large. -/
  full : large group
  /-- Every large set contains the identity. -/
  proper : ∀ {U}, large U → U (Aut.identity P)
  /-- Enlarge a predicate within the group. -/
  upward : ∀ {U V}, large U → (∀ g, group g → U g → V g) → large V
  /-- Two support constraints can be imposed at once. -/
  inter : ∀ {U V}, large U → large V → large (fun g => U g ∧ V g)
  /-- Conjugation preserves largeness. -/
  normal : ∀ {g U}, group g → large U → large (fun k => U (g.inv.comp (k.comp g)))

namespace Symmetries

variable {K : P.Symmetries} {g : P.Aut} {x y : P.Name}

/-- The stabilizer contains an allowed subgroup. -/
def Supported (K : P.Symmetries) (x : P.Name) : Prop :=
  K.large fun g => g.move x = x

theorem supported_of_fixed (K : P.Symmetries) (h : ∀ g, K.group g → g.move x = x) :
    K.Supported x :=
  K.upward K.full (fun g hg _ => h g hg)

theorem Supported.move (h : K.Supported x) (hg : K.group g) : K.Supported (g.move x) := by
  apply K.upward (K.normal hg h)
  intro k _ he
  change (g.inv.comp (k.comp g)).move x = x at he
  rw [Aut.move_comp, Aut.move_comp] at he
  exact g.inv.move_inj (he.trans (g.inv_move x).symm)

/-- Symmetry of the name and of all its descendants. -/
inductive HS (K : P.Symmetries) : P.Name → Prop
  | intro (x : P.Name) (supported : K.Supported x)
      (below : ∀ y, P.nameGraph.Child y x → HS K y) : HS K x

theorem HS.supported (h : K.HS x) : K.Supported x := by
  cases h with | intro _ hs _ => exact hs

theorem HS.child (h : K.HS x) (he : P.nameGraph.Child y x) : K.HS y := by
  cases h with | intro _ _ hc => exact hc _ he

theorem HS.move (h : K.HS x) (hg : K.group g) : K.HS (g.move x) := by
  induction h with
  | intro x hs _ ih =>
    refine .intro _ (hs.move hg) ?_
    intro a ha
    obtain ⟨y, rfl⟩ := g.move_onto a
    exact ih y ((g.child _ _).mp ha)

theorem hs_empty (K : P.Symmetries) : K.HS P.empty := by
  refine .intro _ (K.supported_of_fixed (fun g _ => g.move_empty)) ?_
  rintro y ⟨p, he⟩
  exact (no_edge_empty y p he).elim

theorem hereditary (K : P.Symmetries) : P.nameGraph.Hereditary K.HS :=
  fun hx he => hx.child ⟨_, he⟩

theorem inhabited (K : P.Symmetries) : ∃ x, K.HS x := ⟨_, K.hs_empty⟩

/-- Forcing on the hereditarily symmetric names. -/
abbrev model (K : P.Symmetries) : NameModel P := P.nameGraph.restrict K.inhabited

/-- Admitted names carry the proof of hereditary symmetry. -/
abbrev Name (K : P.Symmetries) := K.model.Name

/-- The induced action on admitted names. -/
def rename (K : P.Symmetries) {g : P.Aut} (hg : K.group g) (x : K.Name) : K.Name :=
  ⟨g.move x.val, x.property.move hg⟩

theorem rename_onto (hg : K.group g) (y : K.Name) : ∃ x, K.rename hg x = y :=
  ⟨K.rename (K.inverse hg) y, Subtype.ext (g.move_inv y.val)⟩

end Symmetries

end ForcingOrder

end TopologyByExample.Forcing
