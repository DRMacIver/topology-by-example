/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Combinatorics.SimpleGraph.Metric
public import TopologyByExample.Theorems.FiniteT0
public import TopologyByExample.Wip.FiniteT0FullEdgePath

/-!
# Spanning trees of the comparability graph

In a partial order with the upper set topology, the set of points joined to a given point by
a chain of comparabilities is both an upper set and a lower set, hence open and closed. In a
connected space the comparability graph is therefore connected, and the graph distance to a
root gives a rooted spanning tree (`TopologyByExample.FinitePoset.EdgePath.RootedTree`): each
other point is adjacent to a point nearer the root. Together with
`TopologyByExample.FinitePoset.EdgePath.fundamentalGroupMulEquiv` this presents the
fundamental group of every connected finite T₀ space by its edge-path group.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FinitePoset.EdgePath

universe u

variable (X : Type u) [PartialOrder X]

/-- The comparability graph: distinct points are adjacent when they are comparable. -/
def comparabilityGraph : SimpleGraph X := SimpleGraph.fromRel (· < ·)

variable {X}

theorem comparabilityGraph_adj_iff {a b : X} :
    (comparabilityGraph X).Adj a b ↔ a < b ∨ b < a := by
  rw [comparabilityGraph, SimpleGraph.fromRel_adj]
  exact ⟨fun h ↦ h.2, fun h ↦ ⟨by rcases h with h | h <;> [exact h.ne; exact h.ne'], h⟩⟩

/-- A point other than the root has a comparable neighbour nearer the root. -/
theorem exists_parent {x₀ v : X} (hr : (comparabilityGraph X).Reachable v x₀) (hv : v ≠ x₀) :
    ∃ w, (w < v ∨ v < w) ∧
      (comparabilityGraph X).dist w x₀ < (comparabilityGraph X).dist v x₀ := by
  obtain ⟨p, hp⟩ := hr.exists_walk_length_eq_dist
  cases p with
  | nil => exact absurd rfl hv
  | cons h q =>
    refine ⟨_, (comparabilityGraph_adj_iff.mp h).symm, ?_⟩
    have := SimpleGraph.dist_le q
    rw [SimpleGraph.Walk.length_cons] at hp
    omega

open scoped Classical in
/-- The rooted spanning tree given by the graph distance to the root. -/
noncomputable def RootedTree.ofReachable (x₀ : X)
    (h : ∀ v, (comparabilityGraph X).Reachable v x₀) : RootedTree x₀ where
  parent v := if hv : v = x₀ then v else (exists_parent (h v) hv).choose
  depth v := (comparabilityGraph X).dist v x₀
  comparable v hv := by
    simp only [hv, ↓reduceDIte]
    exact (exists_parent (h v) hv).choose_spec.1
  depth_lt v hv := by
    simp only [hv, ↓reduceDIte]
    exact (exists_parent (h v) hv).choose_spec.2

variable [TopologicalSpace X] [Topology.IsUpperSet X]

/-- In a preconnected space every point is joined to every other by a chain of
comparabilities. -/
theorem reachable_of_preconnectedSpace [PreconnectedSpace X] (v x₀ : X) :
    (comparabilityGraph X).Reachable v x₀ := by
  let S : Set X := {v | (comparabilityGraph X).Reachable v x₀}
  have step {a b : X} (hab : a ≤ b ∨ b ≤ a) (ha : a ∈ S) : b ∈ S := by
    rcases eq_or_ne a b with rfl | hne
    · exact ha
    have hadj : (comparabilityGraph X).Adj b a := comparabilityGraph_adj_iff.mpr <| by
      rcases hab with hab | hab
      · exact Or.inr (hab.lt_of_ne hne)
      · exact Or.inl (hab.lt_of_ne hne.symm)
    exact hadj.reachable.trans ha
  have hS : IsClopen S :=
    ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr fun _ _ hab ha ↦ step (Or.inr hab) ha,
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ hab ha ↦ step (Or.inl hab) ha⟩
  rcases isClopen_iff.mp hS with h | h
  · exact absurd (h ▸ SimpleGraph.Reachable.refl x₀ : x₀ ∈ (∅ : Set X)) (notMem_empty _)
  · exact (h ▸ mem_univ v : v ∈ S)

/-- A preconnected space has a rooted spanning tree at each point. -/
theorem nonempty_rootedTree [PreconnectedSpace X] (x₀ : X) : Nonempty (RootedTree x₀) :=
  ⟨RootedTree.ofReachable x₀ fun v ↦ reachable_of_preconnectedSpace v x₀⟩

/-- **Edge-path presentation.** The fundamental group of a preconnected partial order with
the upper set topology is presented by its edge-path group, for some rooted spanning tree. -/
theorem exists_fundamentalGroup_mulEquiv [PreconnectedSpace X] [DecidableLT X] (x₀ : X) :
    ∃ T : RootedTree x₀, Nonempty (FundamentalGroup X x₀ ≃* EdgePathGroup T) :=
  let T := (nonempty_rootedTree x₀).some
  ⟨T, ⟨fundamentalGroupMulEquiv T⟩⟩

/-- **Edge-path presentation for finite spaces.** The fundamental group of a connected
finite T₀ space is presented by the edge-path group of its specialization order. -/
theorem FiniteT0.exists_fundamentalGroup_mulEquiv {Y : Type u} [TopologicalSpace Y] [Finite Y]
    [T0Space Y] [PreconnectedSpace Y] (y₀ : Y) :
    letI := specializationOrder Y
    ∃ T : RootedTree y₀,
      Nonempty (FundamentalGroup Y y₀ ≃* @EdgePathGroup Y _ y₀ T (Classical.decRel _)) := by
  let := specializationOrder Y
  have := TopologyByExample.FiniteT0.isUpperSet_specializationOrder Y
  let : DecidableLT Y := Classical.decRel _
  exact EdgePath.exists_fundamentalGroup_mulEquiv y₀

end TopologyByExample.FinitePoset.EdgePath
