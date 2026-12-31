/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DenseChains.Internal
public import TopologyByExample.Theorems.UniverseProperties.DenseChains
import all TopologyByExample.Forcing.ConvergenceModels.TowerFamilyInternal
import TopologyByExample.Forcing.Principles.Coding

/-!
# Interpreting the chain principle

The graph of the list is a binary relation between subsets of the natural numbers. Coding
it by pairs of sets gives both directions of the interpretation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.DenseChain

open TransitiveModel MillerBridge UniverseCode

private theorem denseList_iff (D : ZFSet.{0}) :
    DenseList (powersetIn U ZFSet.omega) D ↔
      ∀ i (A : Set ℕ), A.Infinite → ∃ B : Set ℕ, B.Infinite ∧ B ⊆ A ∧ B ∈ R.rel R D i := by
  unfold DenseList
  simp only [R.all_iff, R.ex_iff, MillerBridge.infinite_iff, MillerBridge.subset_iff]
  rfl

private theorem chain_iff (C : Set (Set ℕ)) :
    Chain (R.subsetCode C) ↔ (∀ B ∈ C, B.Infinite) ∧
      ∀ B ∈ C, ∀ A ∈ C, B ⊆* A ∨ A ⊆* B := by
  unfold Chain
  simp only [R.all_subset_iff, MillerBridge.infinite_iff, TowerFamily.almostSubset_iff]

/-- In the universe the set-theoretic statement is equivalent to meeting dense families
by a chain of infinite sets of natural numbers. -/
theorem PrincipleIn.univ_iff : PrincipleIn (Set.univ : Set ZFSet.{0}) ↔ DenseChains := by
  unfold PrincipleIn DenseChains
  refine R.all_rel_iff R fun D ↦ ?_
  rw [denseList_iff]
  refine imp_congr_right fun _ ↦ ?_
  rw [R.pow.ex_iff]
  refine exists_congr fun C ↦ ?_
  change (Chain (R.subsetCode C) ∧ ∀ i ∈ powersetIn U ZFSet.omega,
    ∃ B ∈ R.subsetCode C, ZFSet.pair i B ∈ D) ↔ _
  rw [chain_iff, and_assoc, R.all_iff]
  simp only [R.ex_subset_iff]
  rfl

end TopologyByExample.Forcing.DenseChain
