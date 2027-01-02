/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaJoins.Tests
public import TopologyByExample.Theorems.AlphaBranch.BranchProfile
import all TopologyByExample.Theorems.PairAlternativeAlpha
import all TopologyByExample.Spaces.PsiBranches
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Additivity for the first and second branch tests

Testing against a union of sets of labels amounts to testing
against every part. For the second property the λ′-sets can be
combined separately below the bounding number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

namespace Orthogonal

/-- The topology orthogonal to a union of families detects exactly
convergence in every component topology. -/
theorem joint {I : Type} (A : I → Set (Set ℕ)) :
    @JointConvergence I ℕ (topology (⋃ i, A i)) 0 (fun i ↦ topology (A i)) := by
  intro S
  simp only [converges_iff, Avoids, mem_iUnion]
  constructor
  · exact fun h i a ha ↦ h a ⟨i, ha⟩
  rintro h a ⟨i, ha⟩
  exact h i a ha

end Orthogonal

namespace Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 PiNat

variable {I : Type} {T : I → Set Bits}

private theorem union_branches (T : I → Set Bits) :
    range (branches (⋃ i, T i)).trace = ⋃ i, range (branches (T i)).trace := by
  ext a
  constructor
  · rintro ⟨⟨x, hx⟩, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨i, ⟨x, hi⟩, rfl⟩
  intro h
  obtain ⟨i, ⟨x, hx⟩, rfl⟩ := mem_iUnion.mp h
  exact ⟨⟨x, mem_iUnion.mpr ⟨i, hx⟩⟩, rfl⟩

private theorem test (T : Set Bits) {k : Kind} :
    Space k (branches T).compactum ↔
      @Selects ℕ (topology (range (branches T).trace)) k 0 :=
  Psi.space_iff_selects (branches T).almostDisjoint (converges_iff _)

/-- Fewer than 𝔟 sets of labels yielding α₁ can be combined. -/
theorem one_union (hi : #I < boundingNumber) (h : ∀ i, Space .one (branches (T i)).compactum) :
    Space .one (branches (⋃ i, T i)).compactum := by
  rw [test, union_branches]
  let := topology (⋃ i, range (branches (T i)).trace)
  exact (joint (fun i ↦ range (branches (T i)).trace)).one hi fun i ↦ (test _).mp (h i)

/-- Fewer than 𝔱 sets of labels yielding α₂ can be combined. -/
theorem two_union_small (hi : #I < towerNumber)
    (h : ∀ i, Space .two (branches (T i)).compactum) :
    Space .two (branches (⋃ i, T i)).compactum := by
  rw [test, union_branches]
  let := topology (⋃ i, range (branches (T i)).trace)
  exact (joint (fun i ↦ range (branches (T i)).trace)).two_three hi (.inl rfl)
    fun i ↦ (test _).mp (h i)

private theorem cylinder_shrink {y : Bits} {U : Set Bits} (hu : IsOpen U) (hy : y ∈ U) :
    ∃ m, cylinder y m ⊆ U := by
  obtain ⟨_, ⟨z, m, rfl⟩, hz, hs⟩ :=
    (isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hy hu
  exact ⟨m, fun _ hx ↦ hs (mem_cylinder_iff.mpr fun k hk ↦
    (mem_cylinder_iff.mp hx k hk).trans (mem_cylinder_iff.mp hz k hk))⟩

/-- The union of fewer than 𝔟 λ′-sets is λ′. -/
theorem lambdaPrime_union (hi : #I < boundingNumber) (h : ∀ i, LambdaPrime (T i)) :
    LambdaPrime (⋃ i, T i) := by
  apply lambdaPrime_iff_gdelta.mpr
  intro C hc
  rcases C.eq_empty_or_nonempty with rfl | hn
  · exact ⟨∅, isOpen_empty.isGδ, Subset.rfl, fun _ _ hx ↦ hx⟩
  obtain ⟨z, hz⟩ := hc.exists_eq_range hn
  let y (n : ℕ) := z n.unpair.1
  have hy (n) : y n ∈ C := hz.symm ▸ mem_range_self _
  choose K hk hd ht using fun i ↦ h i C hc
  let V (i n) := (⋃ j ∈ Iic n, K i j)ᶜ
  have ho (i n) : IsOpen (V i n) := ((finite_Iic n).isClosed_biUnion fun j _ ↦ hk i j).isOpen_compl
  have hv (i n) : y n ∈ V i n := by
    intro h'
    obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp h'
    exact disjoint_left.mp (hd i j) hj (hy n)
  choose b hb using fun i n ↦ cylinder_shrink (ho i n) (hv i n)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt ((mk_range_le (f := b)).trans_lt hi)
  let G := ⋂ j, ⋃ n ≥ j, cylinder (y n) (g n)
  refine ⟨G, IsGδ.iInter_of_isOpen fun _ ↦ isOpen_iUnion fun n ↦ isOpen_iUnion
    fun _ ↦ isOpen_cylinder (fun _ ↦ Bool) _ _, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, rfl⟩ := hz.subset hx
    refine mem_iInter.mpr fun j ↦ mem_iUnion₂.mpr ⟨Nat.pair i j, Nat.right_le_pair _ _, ?_⟩
    simpa only [y, Nat.unpair_pair] using self_mem_cylinder (z i) (g (Nat.pair i j))
  intro x hx hxG
  by_contra hn
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨j, hj⟩ := ht i x hi hn
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg _ (mem_range_self i))
  obtain ⟨n, hn, h'⟩ := mem_iUnion₂.mp (mem_iInter.mp hxG (max j N))
  exact hb i n (cylinder_anti _ (hN n ((le_max_right _ _).trans hn)) h')
    (mem_iUnion₂.mpr ⟨j, (le_max_left _ _).trans hn, hj⟩)

end Branch

end TopologyByExample.Alpha
