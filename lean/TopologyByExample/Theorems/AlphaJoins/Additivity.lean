/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaJoins.BranchUnion
public import TopologyByExample.Theorems.AlphaBranch.Sizes

/-!
# The size cutoffs for combining branches

For α₂ one may use separately the λ′ members, below 𝔟,
and all remaining members, below 𝔱. Singletons witness the
sharp bound 𝔟 for α₁ and λ′, and for α₂ when 𝔱 equals 𝔟.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 CardinalCharacteristics

variable {T : Set Bits}

variable {I : Type} {U : I → Set Bits}

/-- Unions of fewer than 𝔟 label sets yielding α₂ still yield
α₂ if fewer than 𝔱 of the label sets fail the λ condition. -/
theorem two_union (hb : #I < boundingNumber)
    (ht : #{i | ¬LambdaSet (U i)} < towerNumber)
    (h : ∀ i, Space .two (branches (U i)).compactum) :
    Space .two (branches (⋃ i, U i)).compactum := by
  classical
  let A := {i | LambdaSet (U i)}
  let B := {i | ¬LambdaSet (U i)}
  let L := ⋃ i : A, U i
  have hl : LambdaPrime L := lambdaPrime_union ((mk_subtype_le _).trans_lt hb)
    (fun i ↦ (two_iff i.property).mp (h i))
  let V : Option B → Set Bits
    | none => L
    | some i => U i
  have he : (⋃ i, U i) = ⋃ i, V i := by
    apply Subset.antisymm
    · refine iUnion_subset fun i x hx ↦ ?_
      by_cases ha : i ∈ A
      · exact mem_iUnion.mpr ⟨none, mem_iUnion.mpr ⟨⟨i, ha⟩, hx⟩⟩
      exact mem_iUnion.mpr ⟨some ⟨i, ha⟩, hx⟩
    refine iUnion_subset ?_
    rintro (_ | i)
    · exact iUnion_subset fun i ↦ subset_iUnion U i
    exact subset_iUnion U i
  have hc : #(Option B) < towerNumber := by
    rw [mk_option]
    exact add_lt_of_lt aleph0_lt_towerNumber.le ht
      (one_lt_aleph0.trans aleph0_lt_towerNumber)
  rw [he]
  refine two_union_small hc ?_
  rintro (_ | i)
  · exact two_of_lambdaPrime hl
  exact h i

/-- A λ-set of exactly 𝔟 singleton labels witnesses all the upper
bounds simultaneously. Every individual label has the first property
and is λ′, but the union fails α₂ and hence fails λ′. -/
theorem sharp_union :
    ∃ U : Set Bits, #U = boundingNumber ∧ LambdaSet U ∧
      (∀ x ∈ U, LambdaPrime {x} ∧ Space .one (branches {x}).compactum) ∧
      ¬LambdaPrime U ∧ ¬Space .two (branches U).compactum := by
  obtain ⟨U, hu, hp, -, -, hn⟩ := pseudonormal_third
  refine ⟨U, hu, (branches.pseudonormalSpace_iff _).mp hp, fun x _ ↦ ?_,
    fun hl ↦ hn (two_of_lambdaPrime hl), hn⟩
  have hs : #({x} : Set Bits) < boundingNumber := by
    rw [mk_singleton]
    exact one_lt_aleph0.trans aleph0_lt_boundingNumber
  exact ⟨lambdaPrime_of_small hs, one_of_small hs⟩

end TopologyByExample.Alpha.Branch
