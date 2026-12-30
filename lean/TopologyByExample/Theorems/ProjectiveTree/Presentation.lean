/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SouslinDowker.Tree

/-!
# Colourings of Souslin trees with a topology on the points

We use the prefix order as a second way to study open sets. After
moving up the tree, all extensions having colours in an appropriate
open set must land in a given neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

open SouslinDowker

/-- A space presented by the nodes of a Souslin tree, with a continuous
colour map. Every colour occurs above every node. A neighbourhood at
a node can be guaranteed on extensions of some higher node by a condition
on the colour alone. -/
structure Presentation (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] where
  /-- The underlying tree, ordered by initial segment. -/
  tree : Tree
  /-- Points indexed by the tree. -/
  point : tree.Node → X
  /-- Every point is represented. -/
  onto : Surjective point
  /-- The colour of a point. -/
  colour : X → Y
  /-- The colour map is continuous. -/
  continuous : Continuous colour
  /-- Every colour occurs among extensions of any node. -/
  full : ∀ s y, ∃ x, tree.Prefix s x ∧ colour (point x) = y
  /-- On some higher cone a colour neighbourhood suffices for
  membership in the given open set. -/
  refine_open : ∀ U, IsOpen U → ∀ x, point x ∈ U →
    ∃ s V, tree.Prefix x s ∧ IsOpen V ∧ colour (point x) ∈ V ∧
      ∀ z, tree.Prefix s z → colour (point z) ∈ V → point z ∈ U

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace Presentation

variable (P : Presentation X Y)

/-- The colour map is open. -/
theorem open_colour : IsOpenMap P.colour := by
  intro U hu
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro _ ⟨x,hx,rfl⟩
  obtain ⟨s,rfl⟩ := P.onto x
  obtain ⟨t,V,-,hv,hm,hs⟩ := P.refine_open U hu s hx
  refine ⟨V,fun y hy ↦ ?_,hv,hm⟩
  obtain ⟨z,hz,rfl⟩ := P.full t y
  exact ⟨P.point z,hs z hz hy,rfl⟩

end Presentation

/-- Given any set of nodes, its prefix-minimal members form a countable
subset with a prefix of every member of the set. -/
theorem first_nodes (T : Tree) (A : Set T.Node) :
    ∃ M ⊆ A, M.Countable ∧ ∀ x ∈ A, ∃ s ∈ M, T.Prefix s x := by
  let M := {s ∈ A | ∀ t ∈ A, T.Prefix t s → T.height s ≤ T.height t}
  refine ⟨M,fun _ h ↦ h.1,T.antichains M ?_,fun x hx ↦ ?_⟩
  · intro s hs t ht hne hp
    exact hne (T.eq_of_prefix hp (le_antisymm (T.height_le hp) (ht.2 _ hs.1 hp)))
  let H := T.height '' {s ∈ A | T.Prefix s x}
  have hn : H.Nonempty := ⟨_,x,⟨hx,T.refl _⟩,rfl⟩
  obtain ⟨s,⟨hs,hp⟩,he⟩ := wellFounded_lt.min_mem H hn
  refine ⟨s,⟨hs,fun t ht h ↦ ?_⟩,hp⟩
  rw [he]
  exact le_of_not_gt (wellFounded_lt.not_lt_min H ⟨t,⟨ht,T.trans h hp⟩,rfl⟩)

end TopologyByExample.ProjectiveTree
