/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Blocks

/-!
# Partition into full blocks by testing disjoint sets of atoms

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

variable {t : Scale} {K : Type} [TopologicalSpace K] [T2Space K] (M : Matrix t K)

/-- One block contains those ultrafilters passing none of the other tests.
Each remaining block is defined by a single positive test. -/
theorem full_partition (hk : #K ≤ #t.Atom) :
    ∃ C : t.Atom → Set (Set t.Atom), (⋃ i, block M (C i)) = univ ∧
      Pairwise (fun i j ↦ Disjoint (block M (C i)) (block M (C j))) ∧
      ∀ i, Full (onBlock M (C i)) t.bound := by
  classical
  obtain ⟨A, hd, ha⟩ := disjoint_full M hk
  let z := Classical.arbitrary t.Atom
  let C (i : t.Atom) := if i = z then (fun j ↦ (A j)ᶜ) '' {z}ᶜ else {A i}
  have pos {i : t.Atom} (hi : i ≠ z) (x : Space M) :
      x ∈ block M (C i) ↔ A i ∈ (forget M x).val := by
    simp only [block, C, ite_eq_right hi, mem_ofPred_eq, mem_singleton_iff, forall_eq]
  have neg (x : Space M) :
      x ∈ block M (C z) ↔ ∀ j, j ≠ z → A j ∉ (forget M x).val := by
    simp only [block, C, ite_eq_left, mem_ofPred_eq, forall_mem_image, mem_compl_iff,
      mem_singleton_iff, Ultrafilter.compl_mem_iff_notMem]
  refine ⟨C, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_,
    fun i j hij ↦ disjoint_left.mpr ?_, fun i ↦ block_full M ?_ (ha i)⟩
  · by_cases h : ∃ j, j ≠ z ∧ A j ∈ (forget M x).val
    · obtain ⟨j, hj, hp⟩ := h
      exact ⟨j, (pos hj x).mpr hp⟩
    exact ⟨z, (neg x).mpr (fun j hj hv ↦ h ⟨j, hj, hv⟩)⟩
  · intro x h₁ h₂
    by_cases hi : i = z
    · subst i
      exact (neg x).mp h₁ j hij.symm ((pos hij.symm x).mp h₂)
    by_cases hj : j = z
    · subst j
      exact (neg x).mp h₂ i hi ((pos hi x).mp h₁)
    obtain ⟨a, hai, haj⟩ := Filter.nonempty_of_mem (inter_mem
      (f := ((forget M x).val : Filter t.Atom)) ((pos hi x).mp h₁) ((pos hj x).mp h₂))
    exact disjoint_left.mp (hd hij) hai haj
  intro B hb
  by_cases hi : i = z
  · subst i
    simp only [C, ite_eq_left] at hb
    obtain ⟨j, hj, rfl⟩ := hb
    exact fun _ h hz ↦ disjoint_left.mp (hd (show j ≠ z from hj)) hz h
  rw [show C i = {A i} from ite_eq_right hi] at hb
  exact (mem_singleton_iff.mp hb).ge

end

end TopologyByExample.StarUltrafilters
