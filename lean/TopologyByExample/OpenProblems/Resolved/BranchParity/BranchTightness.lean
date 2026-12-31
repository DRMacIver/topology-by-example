/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BranchParity.BranchBoxes

/-!
# Countable tightness from compactness of finite powers of the Cantor set

For a fixed pair of vectors, the set of branches on which their tests agree is open.
An accumulation condition therefore gives open covers of the finite powers of the
Cantor set, one cover for each power and each global depth.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BranchParity

open TopologicalSpace

theorem open_agree (x y : G) : IsOpen {i | Agree i x y} := by
  classical
  refine isOpen_iff_forall_mem_open.mpr fun i hi ↦ ?_
  obtain ⟨m, hm⟩ := separate (insert i ((vec x).support ∪ (vec y).support))
  have hx : ∀ a ∈ (vec x).support, node m a = node m i → a = i :=
    fun _ ha ↦ hm (Finset.mem_insert_of_mem (Finset.mem_union_left _ ha))
      (Finset.mem_insert_self ..)
  have hy : ∀ a ∈ (vec y).support, node m a = node m i → a = i :=
    fun _ ha ↦ hm (Finset.mem_insert_of_mem (Finset.mem_union_right _ ha))
      (Finset.mem_insert_self ..)
  have hc : Continuous (node m) := continuous_pi fun k ↦ continuous_apply k.val
  refine ⟨node m ⁻¹' {node m i}, ?_, (isOpen_discrete _).preimage hc, rfl⟩
  intro j hj
  change node m j = node m i at hj
  constructor
  · by_cases he : j = i
    · exact he.symm ▸ hi.1
    have hx' : vec x j = 0 :=
      Finsupp.notMem_support_iff.mp fun h ↦ he (hx j h hj)
    have hy' : vec y j = 0 :=
      Finsupp.notMem_support_iff.mp fun h ↦ he (hy j h hj)
    exact hx'.trans hy'.symm
  · intro n a ha
    rcases le_total n m with h | h
    · exact hi.2 n a (ha.trans (truncate h hj))
    · have he := (truncate h ha).trans hj
      have hmn : m ≤ n + 1 := h.trans (Nat.le_succ _)
      rw [single_branch hmn hx he, single_branch hmn hy he, hi.1]

theorem finite_witness {A : Set G} {x : G} (h : x ∈ closure A) (n m : ℕ) :
    ∃ F ⊆ A, F.Finite ∧ ∀ f : Fin m → C, ∃ y ∈ F,
      (∀ k ≤ n, level k (vec y) = level k (vec x)) ∧ ∀ a, Agree (f a) y x := by
  classical
  let D := A ∩ box x n ∅
  let U (y : D) : Set (Fin m → C) := ⋂ a : Fin m, {f | Agree (f a) y x}
  have ho (y : D) : IsOpen (U y) :=
    isOpen_iInter_of_finite fun a ↦
      (open_agree y x).preimage (show Continuous (fun f : Fin m → C ↦ f a) from
        continuous_apply a)
  have hc : univ ⊆ ⋃ y, U y := by
    intro f _
    let S := Finset.univ.image f
    obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp h (box x n S)
      (clopen_box ..).isOpen (center ..)
    exact mem_iUnion.mpr ⟨⟨y, ha, shrink x le_rfl (Finset.empty_subset _) hy⟩,
      mem_iInter.mpr fun a ↦ hy.2 _ (Finset.mem_image_of_mem _ (Finset.mem_univ a))⟩
  obtain ⟨T, ht⟩ := isCompact_univ.elim_finite_subcover U ho hc
  refine ⟨Subtype.val '' (T : Set D), image_subset_iff.mpr (fun y _ ↦ y.property.1),
    T.finite_toSet.image _, fun f ↦ ?_⟩
  obtain ⟨y, hy, hu⟩ := mem_iUnion₂.mp (ht (mem_univ f))
  exact ⟨y, mem_image_of_mem _ hy, y.property.2.1, mem_iInter.mp hu⟩

instance : CountablyTightSpace G where
  out A x h := by
    choose F hF hfin hw using finite_witness h
    refine ⟨⋃ n, ⋃ m, F n m, iUnion_subset fun n ↦ iUnion_subset (hF n),
      countable_iUnion fun n ↦ countable_iUnion fun m ↦ (hfin n m).countable, ?_⟩
    apply mem_closure_iff.mpr
    intro U hU hu
    obtain ⟨n, S, hs⟩ := basic hU hu
    let e := Fintype.equivFin S
    obtain ⟨y, hy, h₁, h₂⟩ := hw n _ (fun a ↦ (e.symm a).val)
    refine ⟨y, hs ⟨h₁, fun i hi ↦ ?_⟩, mem_iUnion₂.mpr ⟨_, _, hy⟩⟩
    simpa using h₂ (e ⟨i, hi⟩)

end TopologyByExample.OpenProblems.Resolved.BranchParity
