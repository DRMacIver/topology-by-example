/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Meagre
public import TopologyByExample.Theorems.CohenRowTraces.Separation
import all TopologyByExample.Spaces.PsiBranches
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Topology.Separation.GDelta

/-!
# Limits on branch labels under the trace hypothesis

Either α₂ of the compactification or pseudonormality of the
punctured space already forces at most ℵ₁ branches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Cardinal Ordinal

namespace TopologyByExample.Alpha.Branch

open SetTheory.CohenRowTraces Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149

variable {T : Set Bits}

/-- Apply the sparse hull criterion to the cofinal subsequences from the trace test. -/
theorem small_of_two (ht : Traces) (h : Space .two (branches T).compactum) : #T ≤ ℵ₁ := by
  by_contra! hx
  obtain ⟨x⟩ : #Index ≤ #T := by
    rw [mk_toType, card_omega, ← one_add_one_eq_two, ← succ_aleph]
    exact Order.succ_le_of_lt hx
  let y := (Subtype.val : T → Bits) ∘ x
  have hy : Injective y := Subtype.val_injective.comp x.injective
  obtain ⟨D, hd, hc⟩ := ht.closedCovers y
  have : Nonempty Index := mk_ne_zero_iff.mp (by
    rw [mk_toType, card_omega]
    exact (aleph_pos _).ne')
  have hi (n) : (D n).Infinite := by
    intro hf
    obtain ⟨b, hb⟩ := hf.bddAbove
    obtain ⟨i, hgt, hm⟩ := hd n b
    exact hgt.not_ge (hb hm)
  obtain ⟨K, hk, -, hs, he⟩ := sparse_hull h fun n ↦ (hi n).image hy.injOn
  obtain ⟨n, j, hj⟩ := hc K hk fun i ↦ mem_iUnion.mp (hs (x i).property)
  obtain ⟨_, ⟨i, hi, rfl⟩, hn⟩ := (he n j).nonempty
  exact hn (hj i hi)

/-- The puncture condition gives the same size bound by the relative λ-set test. -/
theorem small_of_pseudonormal (ht : Traces) (h : PseudonormalSpace (branches T).Space) :
    #T ≤ ℵ₁ := by
  have hl := (branches.pseudonormalSpace_iff T).mp h
  exact ht.weak_lambda fun A _ hA _ hd ↦ ⟨A, Subset.rfl,
    fun _ hb ha ↦ disjoint_left.mp hd ha hb, hl A hA, hA.isGδ_compl⟩

end TopologyByExample.Alpha.Branch
