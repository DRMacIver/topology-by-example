/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.Topology.Algebra.Group.ClosedSubgroup

/-!
# A countably compact group of dihedral-valued functions

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology DihedralGroup

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3974

/-- The order-six dihedral group, with its finite discrete topology. -/
abbrev D := DihedralGroup 3

/-- Give the finite dihedral group the discrete topology. -/
instance : TopologicalSpace D := ⊥
/-- Every subset of the coordinate group is open. -/
instance : DiscreteTopology D := ⟨rfl⟩
/-- The finite discrete dihedral group is a topological group. -/
instance : IsTopologicalGroup D where

/-- The fixed reflection. -/
abbrev t : D := sr 0

/-- The subgroup fixing one vertex. -/
def vertex : Subgroup D where
  carrier := {x | x = 1 ∨ x = t}
  one_mem' := Or.inl rfl
  mul_mem' := by decide
  inv_mem' := by decide

/-- The subgroup of rotations. -/
def rotations : Subgroup D where
  carrier := {x | ∃ i : ZMod 3, x = r i}
  one_mem' := ⟨0, rfl⟩
  mul_mem' := by decide
  inv_mem' := by decide

/-- A dihedral-valued function is in the group when at most countably many coordinates
lie outside the chosen reflection subgroup. -/
def group : Subgroup (ℝ → D) where
  carrier := {x | {i | x i ∉ vertex}.Countable}
  one_mem' := by simp [vertex]
  mul_mem' {x y} hx hy := (hx.union hy).mono (by
    intro i hi
    by_contra h
    exact hi (vertex.mul_mem (not_not.mp (fun a ↦ h (Or.inl a)))
      (not_not.mp (fun a ↦ h (Or.inr a)))))
  inv_mem' {x} hx := by
    change {i | x i ∉ vertex}.Countable at hx
    apply hx.mono
    intro i hi h
    exact hi (vertex.inv_mem h)

/-- The points in the group with exceptions only in the set s form a compact subspace
when s is countable. -/
theorem compact_box {s : Set ℝ} (hs : s.Countable) :
    IsCompact {x : group | ∀ i ∉ s, x.val i ∈ vertex} := by
  let K := {x : ℝ → D | ∀ i ∉ s, x i ∈ vertex}
  have hk : IsClosed K := by
    simpa only [K, ofPred_forall, preimage, SetLike.mem_coe] using
      isClosed_iInter fun i : ℝ ↦ isClosed_iInter
      fun _ : i ∉ s ↦ (isClosed_discrete (vertex : Set D)).preimage (continuous_apply i)
  have hsub (x : K) : x.val ∈ group :=
    hs.mono (fun i hi ↦ by_contra fun h ↦ hi (x.property i h))
  let f (x : K) : group := ⟨x.val, hsub x⟩
  have hf : Continuous f := continuous_subtypeVal.subtype_mk _
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isCompact
  convert isCompact_range hf using 1
  ext x
  exact ⟨fun h ↦ ⟨⟨x.val, h⟩, rfl⟩, by rintro ⟨a, rfl⟩; exact a.property⟩

/-- Every sequence is contained in a single compact box. -/
theorem group_countablyCompact : CountablyCompactSpace group := by
  constructor
  apply IsCountablyCompact.of_seq_clusterPt
  intro x _
  let s := ⋃ n : ℕ, {i | (x n).val i ∉ vertex}
  have hs : s.Countable := countable_iUnion (fun n ↦ (x n).property)
  obtain ⟨a, _, ha⟩ := (compact_box hs).isCountablyCompact.seq_clusterPt x
    (.of_forall fun n i hi ↦ by_contra fun h ↦ hi (mem_iUnion_of_mem n h))
  exact ⟨a, mem_univ _, ha⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3974
