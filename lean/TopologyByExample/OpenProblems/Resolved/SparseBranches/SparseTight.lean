/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SparseBranches.Masked

/-!
# Countable tightness after restricting the branch tests

For each fixed number of tested branches and each fixed finite depth, use the
Lindelöf property of a finite power of a subspace of the Cantor set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SparseBranches

open TopologicalSpace

open BranchParity

variable {L : Set C}

theorem countable_witness {A : Set (R L)} {x : R L} (h : x ∈ closure A) (n m : ℕ) :
    ∃ F ⊆ A, F.Countable ∧ ∀ f : Fin m → L, ∃ y ∈ F,
      (∀ k ≤ n, level k (vec (val y)) = level k (vec (val x))) ∧
        ∀ a, Agree (f a) (val y) (val x) := by
  classical
  let D := A ∩ cell x n ∅
  let U (y : D) : Set (Fin m → L) :=
    ⋂ a : Fin m, {f | Agree (f a) (val y.val) (val x)}
  have ho (y : D) : IsOpen (U y) := by
    refine isOpen_iInter_of_finite fun a ↦ ?_
    have hc : Continuous fun f : Fin m → L ↦ (f a).val :=
      continuous_subtypeVal.comp (continuous_apply a)
    exact (open_agree (val y.val) (val x)).preimage hc
  have hc : univ ⊆ ⋃ y, U y := by
    intro f _
    let S := Finset.univ.image fun i ↦ (f i).val
    have hS : (S : Set C) ⊆ L := by
      intro i hi
      obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp hi
      exact (f a).property
    obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp h (cell x n S) (open_cell _ _ hS) (center ..)
    exact mem_iUnion.mpr ⟨⟨y, ha, shrink _ le_rfl (Finset.empty_subset _) hy⟩,
      mem_iInter.mpr fun a ↦ hy.2 _ (Finset.mem_image_of_mem _ (Finset.mem_univ a))⟩
  obtain ⟨T, ht, hT⟩ := isLindelof_univ.elim_countable_subcover U ho hc
  refine ⟨Subtype.val '' T, image_subset_iff.mpr (fun y _ ↦ y.property.1),
    ht.image _, fun f ↦ ?_⟩
  obtain ⟨y, hy, hu⟩ := mem_iUnion₂.mp (hT (mem_univ f))
  exact ⟨y, mem_image_of_mem _ hy, y.property.2.1, mem_iInter.mp hu⟩

instance : CountablyTightSpace (R L) where
  out A x h := by
    choose F hF hcount hw using countable_witness h
    refine ⟨⋃ n, ⋃ m, F n m, iUnion_subset fun n ↦ iUnion_subset (hF n),
      countable_iUnion fun n ↦ countable_iUnion (hcount n), ?_⟩
    apply mem_closure_iff.mpr
    intro U hU hu
    obtain ⟨n, S, hS, hs⟩ := basic hU hu
    let e := Fintype.equivFin S
    let f (a) : L := ⟨(e.symm a).val, hS (e.symm a).property⟩
    obtain ⟨y, hy, h₁, h₂⟩ := hw n _ f
    refine ⟨y, hs ⟨h₁, fun i hi ↦ ?_⟩, mem_iUnion₂.mpr ⟨_, _, hy⟩⟩
    simpa [f] using h₂ (e ⟨i, hi⟩)

end TopologyByExample.OpenProblems.Resolved.SparseBranches
