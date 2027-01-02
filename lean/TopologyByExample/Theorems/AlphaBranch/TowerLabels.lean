/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Twins
public import TopologyByExample.Theorems.AlphaBranch.Grid
import all TopologyByExample.Theorems.TinyBundle002
import all TopologyByExample.Theorems.TinyBundle047
import all TopologyByExample.Theorems.TinyBundle051
import all TopologyByExample.Theorems.SparseTwin009

/-!
# An unbounded tower gives a λ-set of branches

A single tower member misses infinitely many terms of every member
of a given countable subfamily. The remaining earlier part has size
less than the bounding number and is a λ′-set.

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

open ScaleSets

/-- The increasing enumerations of an unbounded tower code a λ-set
when each proper initial segment has size below 𝔟. -/
theorem lambda_of_tower {I : Type} [LinearOrder I] {f : I → ℕ → ℕ}
    (hf : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    (hd : ∀ i j, i < j → range (f j) ⊆* range (f i))
    (hc : ∀ i : I, #(Iio i) < boundingNumber) :
    LambdaSet (range fun i ↦ rangeCode (f i)) := by
  let u (i) := rangeCode (f i)
  let X := range u
  intro C hC
  rcases C.eq_empty_or_nonempty with rfl | he
  · exact isOpen_empty.isGδ
  obtain ⟨z, rfl⟩ := hC.exists_eq_range he
  have hi (n) : (support (z n).val).Infinite := by
    obtain ⟨i, he⟩ := (z n).property
    rw [← he, support_rangeCode]
    exact infinite_range_of_injective (hf i).injective
  have hp (p : ℕ) : {k | p ∈ ({k} : Set ℕ)}.Finite :=
    (finite_singleton p).subset fun _ h ↦ Eq.symm h
  obtain ⟨i, hm⟩ := simultaneous_gaps hf hu (fun k ↦ finite_singleton k) hp hi
  simp only [biUnion_of_singleton] at hm
  have hs : #(u '' Iio i) < boundingNumber := mk_image_le.trans_lt (hc i)
  obtain ⟨G, hg, hz, hG⟩ := lambdaPrime_iff_gdelta.mp (lambdaPrime_of_small hs) _
    ((countable_range z).image Subtype.val)
  let H := ⋂ n : ℕ, ⋃ k ∈ Ici n \ range (f i), {x : Bits | x k = true}
  have hh : IsGδ H := IsGδ.iInter_of_isOpen fun _ ↦ isOpen_iUnion fun k ↦
    isOpen_iUnion fun _ ↦ (isOpen_discrete ({true} : Set Bool)).preimage
      (show Continuous (fun x : Bits ↦ x k) from continuous_apply k)
  have he : range z = (Subtype.val : X → Bits) ⁻¹' (G ∩ H) := by
    ext x
    constructor
    · rintro ⟨m, rfl⟩
      refine ⟨hz (mem_image_of_mem _ (mem_range_self m)), mem_iInter.mpr fun n ↦ ?_⟩
      obtain ⟨k, hk, hn⟩ := (hm m).exists_notMem_finite (finite_Iio n)
      exact mem_iUnion₂.mpr ⟨k, ⟨show n ≤ k from le_of_not_gt hn, hk.2⟩, hk.1⟩
    rintro ⟨hx, hx'⟩
    obtain ⟨j, hj⟩ := x.property
    change u j = x.val at hj
    rcases lt_or_ge j i with hij | hij
    · obtain ⟨a, ha, he⟩ := hG _ (mem_image_of_mem u hij) (hj.symm ▸ hx)
      exact (show a = x from Subtype.ext (he.trans hj)) ▸ ha
    have hm : range (f j) ⊆* range (f i) := by
      rcases hij.eq_or_lt with rfl | h
      · exact AlmostSubset.rfl
      exact hd i j h
    obtain ⟨N, hN⟩ := (almostSubset_iff.mp hm).bddAbove
    obtain ⟨k, hk, h'⟩ := mem_iUnion₂.mp (mem_iInter.mp hx' (N + 1))
    have hs' : k ∈ support x.val := h'
    change rangeCode (f j) = x.val at hj
    rw [← hj, support_rangeCode] at hs'
    exact ((Nat.not_succ_le_self N) (hk.1.trans (hN ⟨hs', hk.2⟩))).elim
  rw [he]
  exact (hg.inter hh).preimage continuous_subtypeVal

end TopologyByExample.Alpha.Branch
