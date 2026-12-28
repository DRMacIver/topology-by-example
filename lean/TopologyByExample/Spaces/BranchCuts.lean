/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteBranchTree
import all TopologyByExample.Spaces.CofiniteBranchTree
import Mathlib.Topology.Bases

/-!
# A countable subbasis retaining all the branch cuts

Retain the two sides of every branch separation and the complements
of singletons. Connectedness passes to the resulting coarser topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.BranchCuts

open CofiniteBranchTree

/-- The same vertices as the cofinite branch tree. -/
def Space := CofiniteBranchTree.Space

instance : Countable Space := inferInstanceAs (Countable CofiniteBranchTree.Space)
instance : Nontrivial Space := inferInstanceAs (Nontrivial CofiniteBranchTree.Space)

/-- The side of the cut away from the branch. -/
def other (x : Space) (n : ℕ) : Set Space := {y | y ≠ x ∧ y ∉ branch x n}

/-- Both sides of the cuts and the complements of singletons. -/
def subbasis : Set (Set Space) :=
  (range fun p : Space × ℕ ↦ (branch p.1 p.2 : Set Space)) ∪
  (range fun p : Space × ℕ ↦ other p.1 p.2) ∪
  (range fun x : Space ↦ ({x}ᶜ : Set Space))

instance : TopologicalSpace Space := generateFrom subbasis

instance : SecondCountableTopology Space :=
  ⟨subbasis, ((countable_range _).union (countable_range _)).union (countable_range _), rfl⟩

instance : T1Space Space where
  t1 x := isOpen_compl_iff.mp (isOpen_generateFrom_of_mem (.inr (mem_range_self x)))

private def coarsen (x : CofiniteBranchTree.Space) : Space := x

private theorem continuous_coarsen : Continuous coarsen := by
  refine continuous_generateFrom_iff.mpr ?_
  rintro _ ((⟨⟨x, n⟩, rfl⟩ | ⟨⟨x, n⟩, rfl⟩) | ⟨x, rfl⟩)
  · exact open_branch x n
  · exact open_outside x n
  exact (show IsClosed ({x} : Set CofiniteBranchTree.Space) from
    @isClosed_singleton CofiniteBranchTree.Space _ _ x).isOpen_compl

instance : ConnectedSpace Space := by
  have : ConnectedSpace CofiniteBranchTree.Space := ⟨inferInstance⟩
  exact (show Function.Surjective coarsen from fun x ↦ ⟨x, rfl⟩).connectedSpace continuous_coarsen

private theorem branch_open (x : Space) (n : ℕ) : @IsOpen Space _ (branch x n) :=
  isOpen_generateFrom_of_mem (.inl (.inl (mem_range_self (x, n))))

private theorem other_open (x : Space) (n : ℕ) : IsOpen (other x n) :=
  isOpen_generateFrom_of_mem (.inl (.inr (mem_range_self (x, n))))

theorem cut : CutPointSpace Space := by
  refine ⟨fun x h ↦ ?_⟩
  have cover : ({x}ᶜ : Set Space) ⊆ (branch x 0 : Set Space) ∪ other x 0 :=
    fun z hz ↦ (em (z ∈ branch x 0)).imp_right fun h ↦ ⟨hz, h⟩
  have hne (n : ℕ) : child x n 0 ≠ x := by
    intro he
    have hh := child_mem x n 0
    rw [he] at hh
    exact parent_out x n hh
  obtain ⟨z, -, ha, hb⟩ := h _ _ (branch_open x 0) (other_open x 0) cover
    ⟨_, hne 0, child_mem x 0 0⟩
    ⟨_, hne 1, hne 1, fun hm ↦ (parent_out x 0) ((child_iff.mp hm).resolve_left (by simp))⟩
  exact hb.2 ha

theorem quasiRegular : QuasiRegularSpace Space := by
  rintro U hu ⟨x, hx⟩
  obtain ⟨n, hn⟩ := (hu.preimage continuous_coarsen).2 x hx
  refine ⟨_, branch_open x n, ⟨_, child_mem x n 0⟩, ?_⟩
  intro z hz
  by_contra h
  have ho : z ∈ other x n := ⟨fun he ↦ h (he.symm ▸ hx), fun hm ↦ h (hn n le_rfl hm)⟩
  obtain ⟨a, ha, ha'⟩ := mem_closure_iff.mp hz _ (other_open x n) ho
  exact ha.2 ha'

end TopologyByExample.BranchCuts
