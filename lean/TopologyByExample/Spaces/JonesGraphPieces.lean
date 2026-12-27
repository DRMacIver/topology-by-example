/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphBasic
public import TopologyByExample.Spaces.JonesGraphRecursion
public import TopologyByExample.Spaces.BernsteinGroupAvoid
public import Mathlib.Analysis.Normed.Module.Basic

/-!
# Partial Jones graphs with optional linearity

The same recursion will produce both rigid graphs and rational
vector spaces. The linear version keeps the graph closed under
rational combinations at every stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Cardinal

/-- Two rules for adjoining a point. -/
inductive Mode
  | rigid
  | linear

/-- Closure under adjoining rational multiples of one element to another. -/
def Linear (S : Set Plane) : Prop := ∀ x ∈ S, ∀ y ∈ S, ∀ r : ℚ, x + r • y ∈ S

/-- A partial graph containing the origin and, in the linear case,
closed under rational combinations. -/
structure PartialGraph (m : Mode) where
  /-- Points chosen up to this stage. -/
  graph : Set Plane
  single : Single graph
  zero : 0 ∈ graph
  linear : m = .linear → Linear graph

namespace PartialGraph

variable {m : Mode}

instance : Preorder (PartialGraph m) where
  le p q := p.graph ⊆ q.graph
  le_refl _ := Subset.rfl
  le_trans _ _ _ h k := Subset.trans h k

/-- The initial partial graph. -/
def start (m : Mode) : PartialGraph m where
  graph := {0}
  single := injOn_singleton _ _
  zero := rfl
  linear := by simp [Linear]

private theorem common {I : Type} [LinearOrder I] {f : I → PartialGraph m} (hf : Monotone f)
    {x y : Plane} (hx : x ∈ ⋃ i, (f i).graph) (hy : y ∈ ⋃ i, (f i).graph) :
    ∃ i, x ∈ (f i).graph ∧ y ∈ (f i).graph := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨j, hj⟩ := mem_iUnion.mp hy
  exact ⟨max i j, hf (le_max_left i j) hi, hf (le_max_right i j) hj⟩

theorem upper (m : Mode) : UpperBounds (fun p : PartialGraph m ↦ #p.graph) := by
  intro I _ _ f hf
  have hs : Single (⋃ i, (f i).graph) := by
    intro x hx y hy he
    obtain ⟨i, hi, hj⟩ := common hf hx hy
    exact (f i).single hi hj he
  have hl : m = .linear → Linear (⋃ i, (f i).graph) := by
    intro h x hx y hy r
    obtain ⟨i, hi, hj⟩ := common hf hx hy
    exact mem_iUnion.mpr ⟨i, (f i).linear h _ hi _ hj _⟩
  obtain ⟨i⟩ := ‹Nonempty I›
  refine ⟨⟨_, hs, mem_iUnion.mpr ⟨i, (f i).zero⟩, hl⟩,
    fun j ↦ subset_iUnion (fun k ↦ (f k).graph) j, fun κ hk hi hm ↦ ?_⟩
  exact (mk_iUnion_le _).trans (mul_le_of_le hk hi (ciSup_le' hm))

end PartialGraph

end TopologyByExample.JonesGraph
