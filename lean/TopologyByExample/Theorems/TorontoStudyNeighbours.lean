/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle026
import all TopologyByExample.Theorems.LeafBundle026

/-!
# Graphs on infinite Toronto spaces

In an embedding-invariant undirected graph on a Toronto space,
a single edge forces maximum possible degree at each point,
even after restriction to any full-sized subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology

namespace TopologyByExample

universe u

namespace TorontoSpace

variable {X : Type u} [TopologicalSpace X] [TorontoSpace X] [Infinite X]

/-- A nonempty symmetric irreflexive relation preserved and reflected by all
self-embeddings gives each vertex a full set of neighbours within every
full-sized subset containing that vertex. -/
public theorem full_neighbours (R : X → X → Prop) (hs : ∀ x y, R x y → R y x)
    (hi : ∀ x, ¬ R x x)
    (he : ∀ f : X → X, IsEmbedding f → ∀ x y, R (f x) (f y) ↔ R x y)
    (hn : ∃ x y, R x y) {S : Set X} (h : #X ≤ #S) {x : X} (hx : x ∈ S) :
    #{y | y ∈ S ∧ R x y} = #X := by
  refine le_antisymm (mk_set_le _) ?_
  by_contra! hl
  let D := {y | y ∈ S ∧ R x y}
  have hd : #X ≤ #(S \ D : Set X) := by
    by_contra! hk
    have hm : S ⊆ (S \ D) ∪ D := by
      intro y hy
      exact (em (y ∈ D)).elim Or.inr fun h ↦ Or.inl ⟨hy, h⟩
    exact h.not_gt ((mk_le_mk_of_subset hm).trans_lt
      ((mk_union_le _ _).trans_lt (add_lt_of_lt (aleph0_le_mk X) hk hl)))
  obtain ⟨y, hy, hr⟩ := neighbour R hs he hn (s := S \ D) hd x ⟨hx, fun h ↦ hi _ h.2⟩
  exact hy.2 ⟨hy.1, hr⟩

end TorontoSpace
end TopologyByExample
