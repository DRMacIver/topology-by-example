/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphAssign
public import TopologyByExample.Spaces.JonesGraphTrivial
public import TopologyByExample.Spaces.JonesGraphRecursion

/-!
# Growing the graph and its transformations together

Both parts of a position increase under extension. Taking unions
preserves the graph and stabilizer conditions because each test
mentions only finitely many maps and points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Cardinal

/-- An invariant partial graph together with its prescribed transformations. -/
structure Stage where
  /-- The current group. -/
  maps : Set Skew
  /-- The current partial graph. -/
  graph : Set Plane
  closed : ClosedGroup maps
  stable : Stable maps graph

namespace Stage

instance : Preorder Stage where
  le p q := p.maps ⊆ q.maps ∧ p.graph ⊆ q.graph
  le_refl _ := ⟨Subset.rfl, Subset.rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, h.2.trans k.2⟩

/-- The first stage has no assignments or nonidentity maps. -/
noncomputable def start : Stage := ⟨_, _, closed_refl, stable_empty⟩

/-- A common cardinal bound on maps and points. -/
noncomputable def size (p : Stage) : Cardinal.{0} := max #p.maps #p.graph

theorem start_size : start.size ≤ ℵ₀ := max_le
  (le_aleph0_iff_set_countable.mpr (countable_singleton _))
  (le_aleph0_iff_set_countable.mpr countable_empty)

theorem small_iff {p : Stage} : p.size ≤ ℵ₀ ↔ p.maps.Countable ∧ p.graph.Countable := by
  rw [size, max_le_iff, le_aleph0_iff_set_countable, le_aleph0_iff_set_countable]

variable {I : Type} [LinearOrder I] {f : I → Stage}

theorem union_closed [Nonempty I] (hf : Monotone f) :
    ClosedGroup (⋃ i, (f i).maps) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  refine ⟨mem_iUnion.mpr ⟨i, (f i).closed.refl⟩, ?_, ?_⟩
  · intro g h hg hh
    obtain ⟨i, hi⟩ := mem_iUnion.mp hg
    obtain ⟨j, hj⟩ := mem_iUnion.mp hh
    exact mem_iUnion.mpr ⟨max i j, (f _).closed.trans
      ((hf (le_max_left i j)).1 hi) ((hf (le_max_right i j)).1 hj)⟩
  intro g hg
  obtain ⟨i, hi⟩ := mem_iUnion.mp hg
  exact mem_iUnion.mpr ⟨i, (f i).closed.symm hi⟩

theorem union_stable (hf : Monotone f) :
    Stable (⋃ i, (f i).maps) (⋃ i, (f i).graph) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x hx y hy he
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact (f (max i j)).stable.single
      ((hf (le_max_left i j)).2 hi) ((hf (le_max_right i j)).2 hj) he
  · intro g hg x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hg
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨max i j, (f _).stable.maps _
      ((hf (le_max_left i j)).1 hi) _ ((hf (le_max_right i j)).2 hj)⟩
  intro g hg x hx he
  obtain ⟨i, hi⟩ := mem_iUnion.mp hg
  exact (f i).stable.safe g hi x (fun hm ↦ hx
    (domain_mono (subset_iUnion (fun j ↦ (f j).graph) i) hm)) he

theorem upper : UpperBounds size := by
  intro I _ _ f hf
  refine ⟨⟨_, _, union_closed hf, union_stable hf⟩, ?_, ?_⟩
  · exact fun i ↦ ⟨subset_iUnion (fun j ↦ (f j).maps) i,
      subset_iUnion (fun j ↦ (f j).graph) i⟩
  intro κ hk hi hm
  refine max_le ((mk_iUnion_le _).trans (mul_le_of_le hk hi ?_))
    ((mk_iUnion_le _).trans (mul_le_of_le hk hi ?_))
  · exact ciSup_le' fun i ↦ (max_le_iff.mp (hm i)).1
  exact ciSup_le' fun i ↦ (max_le_iff.mp (hm i)).2

end Stage

end TopologyByExample.JonesGraph
