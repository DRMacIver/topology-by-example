/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ContactRigid.Escape

/-!
# Sparse actions

The contact topologies exist for a countable group acting transitively on a countable set, as
soon as some infinite set of points is met in finitely many points by the fixed points of any
nonidentity element. This file bundles these hypotheses, and the escape condition used for
discontinuity of inversion.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.ContactRigid

/-- A transitive action of a countable group on a countable set, with an infinite set containing
only finitely many fixed points of each nonidentity element. -/
class SparseAction (G X : Type) [Group G] [MulAction G X] : Prop where
  /-- The group is countable. -/
  countable_group : Countable G
  /-- There are countably many points. -/
  countable_points : Countable X
  /-- The action is transitive. -/
  transitive : ∀ x y : X, ∃ g : G, g • x = y
  /-- The set on which fixed points are sparse. -/
  sparse : ∃ D : Set X, D.Infinite ∧ ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite

/-- A sparse action with a point satisfying the escape condition. -/
class EscapingAction (G X : Type) [Group G] [MulAction G X] : Prop extends SparseAction G X where
  /-- The escape condition holds at some point. -/
  escapes : ∃ z : X, Escape G z

namespace SparseAction

variable (G X : Type) [Group G] [MulAction G X] [h : SparseAction G X]
include h

/-- A sparse action moves infinitely many points. -/
theorem infinite : Infinite X := by
  obtain ⟨D, hd, _⟩ := h.sparse
  exact hd.to_type

variable {G} in
/-- A sparse action is faithful. -/
theorem faithful (g : G) (hg : ∀ x : X, g • x = x) : g = 1 := by
  obtain ⟨D, hd, hf⟩ := h.sparse
  by_contra hn
  exact hd ((hf g hn).subset fun x hx ↦ ⟨hx, hg x⟩)

end SparseAction

end TopologyByExample.ContactRigid
