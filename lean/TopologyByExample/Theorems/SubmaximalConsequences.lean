/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalFiltered
public import TopologyByExample.Theorems.DeltaSetSpaceRank
public import TopologyByExample.Theorems.FiniteRemainder
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Compact submaximal spaces

Only finitely many points fail to be isolated. One can keep a
bounded number of cover members unchanged while shrinking the rest
to pairwise disjoint open sets of isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SubmaximalSpace

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]

private theorem finite_rest (h : SubmaximalSpace X) :
    {x : X | ¬ IsOpen ({x} : Set X)}.Finite :=
  h.finite_nonisolated isCompact_univ (subset_univ _) (fun _ hx ↦ hx)

/-- A compact submaximal space is hereditarily paracompact. -/
theorem hereditarilyParacompact (h : SubmaximalSpace X) : HereditarilyParacompactSpace X :=
  hereditarilyParacompact_of_finite_and_isolated h.finite_rest (fun _ hx ↦ by_contra hx)

/-- A bound on the exceptional points makes all the sublevel sets closed. -/
theorem deltaSet (h : SubmaximalSpace X) : DeltaSetSpace X := by
  refine DeltaSetSpace.iff_majorants.mpr fun f ↦ ?_
  obtain ⟨M, hM⟩ := (h.finite_rest.image f).bddAbove
  refine ⟨fun x ↦ max M (f x), fun x ↦ le_max_right _ _, fun n ↦ ?_⟩
  by_cases hn : M ≤ n
  · refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨{x}, singleton_subset_iff.mpr hx, ?_, rfl⟩)
    exact by_contra fun ho ↦ hx (max_le hn ((hM (mem_image_of_mem f ho)).trans hn))
  · have he : {x | max M (f x) ≤ n} = ∅ :=
      eq_empty_of_forall_notMem fun x hx ↦ hn ((le_max_left M (f x)).trans hx)
    rw [he]
    exact isClosed_empty

/-- The number of nonisolated points bounds the covering dimension. -/
theorem finiteDimensional (h : SubmaximalSpace X) : FiniteDimensionalSpace X := by
  classical
  let F := {x : X | ¬ IsOpen ({x} : Set X)}
  refine ⟨F.ncard, ?_⟩
  intro m U ho hc
  choose a ha using fun x : X ↦ mem_iUnion.mp (hc.symm.subset (mem_univ x))
  let I := a '' F
  let V : Fin m → Set X := fun i ↦ if i ∈ I then U i else a ⁻¹' {i}
  have hm (x : X) : x ∈ V (a x) := by
    dsimp only [V]
    split
    · exact ha x
    · rfl
  refine ⟨V, ?_, ?_, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨_, hm x⟩, ?_⟩
  · intro i
    dsimp only [V]
    split
    · exact ho i
    · rename_i hi
      refine isOpen_iff_forall_mem_open.mpr fun x hx ↦
        ⟨{x}, singleton_subset_iff.mpr hx, ?_, rfl⟩
      exact by_contra fun hn ↦ hi ⟨x, hn, hx⟩
  · intro i
    dsimp only [V]
    split
    · exact Subset.rfl
    · intro x hx
      exact (show a x = i from hx) ▸ ha x
  · intro x
    have hs : {i : Fin m | x ∈ V i} ⊆ insert (a x) I := by
      intro i hi
      by_cases he : i ∈ I
      · exact .inr he
      change x ∈ V i at hi
      rw [show V i = a ⁻¹' {i} from ite_eq_right he] at hi
      exact .inl (show a x = i from hi).symm
    exact (ncard_le_ncard hs).trans ((ncard_insert_le _ _).trans
      (Nat.add_le_add_right (ncard_image_le h.finite_rest) 1))

end TopologyByExample.SubmaximalSpace
