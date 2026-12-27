/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemBasic
public import TopologyByExample.Theorems.LocalProperties

/-!
# Compact clopen ladder neighbourhoods

The isolated nodes form a dense set. Each tip has a decreasing
basis of compact clopen countable neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Data

open Set Topology TopologicalSpace Space

variable {I N : Type} (A : Data I N)

/-- The closed discrete set of tips. -/
def tips : Set A.Space := range tip

@[simp] theorem tip_mem_tips (i : I) : tip i ∈ A.tips := mem_range_self _

@[simp] theorem node_notMem_tips (u : N) : node u ∉ A.tips := by simp [tips]

theorem isClosed_tips : IsClosed A.tips := by
  rw [← isOpen_compl_iff, isOpen_iff]
  exact fun i hi ↦ (hi (A.tip_mem_tips i)).elim

theorem isDiscrete_tips : IsDiscrete A.tips := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨i, rfl⟩
  refine ⟨_, A.isOpen_basic i 0, ?_⟩
  ext p
  cases p <;> simp

theorem avoid {i j : I} (h : i ≠ j) :
    ∃ k, ∀ l, Disjoint (A.basic i k) (A.basic j l) := by
  obtain ⟨k, hk⟩ := A.apart h
  refine ⟨k, fun l ↦ disjoint_left.mpr ?_⟩
  rintro (a | u) hi hj
  · exact h ((tip_mem_basic.mp hi).symm.trans (tip_mem_basic.mp hj))
  obtain ⟨n, hn, rfl⟩ := node_mem_basic.mp hi
  obtain ⟨m, _, he⟩ := node_mem_basic.mp hj
  exact hk n hn ⟨m, he⟩

theorem isClopen_basic (i : I) (k : ℕ) : IsClopen (A.basic i k) := by
  refine ⟨?_, A.isOpen_basic i k⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  intro j hj
  obtain ⟨l, hl⟩ := A.avoid (mt tip_mem_basic.mpr hj)
  exact ⟨l, disjoint_left.mp (hl k)⟩

instance : T1Space A.Space where
  t1 p := by
    cases p with
    | tip i =>
      exact isClosed_of_subset_discrete_closed
        (singleton_subset_iff.mpr (A.tip_mem_tips i)) A.isDiscrete_tips A.isClosed_tips
    | node u =>
      rw [← isOpen_compl_iff, isOpen_iff]
      intro i _
      have h : ∃ k, ∀ n ≥ k, A.s i n ≠ u := by
        by_cases hu : u ∈ range (A.s i)
        · obtain ⟨m, rfl⟩ := hu
          exact ⟨m + 1, fun n hn he ↦ Nat.ne_of_gt hn (A.inj i he)⟩
        exact ⟨0, fun n _ he ↦ hu ⟨n, he⟩⟩
      obtain ⟨k, hk⟩ := h
      refine ⟨k, fun p hp he ↦ ?_⟩
      rw [mem_singleton_iff.mp he] at hp
      obtain ⟨n, hn, hs⟩ := node_mem_basic.mp hp
      exact hk n hn hs

instance : ZeroDimensionalSpace A.Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ↦ IsClopen.isOpen) ?_
  rintro (i | u) W hp hw
  · obtain ⟨k, hk⟩ := basic_of_open hw hp
    exact ⟨_, A.isClopen_basic i k, rfl, hk⟩
  exact ⟨_, ⟨isClosed_singleton, A.isOpen_node u⟩, rfl, singleton_subset_iff.mpr hp⟩

theorem t2 : T2Space A.Space := by infer_instance

theorem countable_basic (i : I) (k : ℕ) : (A.basic i k).Countable := by
  refine ((countable_range fun n ↦ (node (A.s i n) : A.Space)).insert (tip i)).mono ?_
  rintro (j | u) hp
  · exact .inl (congrArg tip (tip_mem_basic.mp hp))
  obtain ⟨n, _, rfl⟩ := node_mem_basic.mp hp
  exact .inr (mem_range_self n)

instance : LocallyCountableSpace A.Space where
  out p := by
    cases p with
    | tip i => exact ⟨_, (A.isOpen_basic i 0).mem_nhds rfl, A.countable_basic i 0⟩
    | node u => exact ⟨_, (A.isOpen_node u).mem_nhds rfl, countable_singleton _⟩

theorem dense_nodes : Dense (range (node : N → A.Space)) := by
  intro p
  refine mem_closure_iff.mpr fun U ho hp ↦ ?_
  cases p with
  | tip i =>
    obtain ⟨k, hk⟩ := basic_of_open ho hp
    exact ⟨_, hk (node_mem_basic.mpr ⟨k, le_rfl, rfl⟩), mem_range_self _⟩
  | node u => exact ⟨_, hp, mem_range_self _⟩

end TopologyByExample.LadderSystems.Data
