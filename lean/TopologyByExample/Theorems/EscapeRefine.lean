/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Tactic.TypeStar

/-!
# Finite open refinements over subsets

Measure multiplicity throughout the ambient space, so bounds can be
added when we concatenate refinements over different subsets. A closed
set covered by finitely many members of the assignment can be treated
using the ambient covering dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Escape

variable {X : Type*} [TopologicalSpace X]

/-- A finite open refinement covering the given set, with at most `k` members
through each point of the ambient space. -/
def Refines (W : X → Set X) (K : Set X) (k : ℕ) : Prop :=
  ∃ (m : ℕ) (T : Fin m → Set X) (r : Fin m → X),
    (∀ i, IsOpen (T i)) ∧ (∀ i, T i ⊆ W (r i)) ∧
    (∀ x ∈ K, ∃ i, x ∈ T i) ∧ ∀ x, {i | x ∈ T i}.ncard ≤ k

/-- The empty family covers the empty set. -/
theorem Refines.empty (W : X → Set X) (k : ℕ) : Refines W ∅ k := by
  refine ⟨0, Fin.elim0, Fin.elim0, fun i ↦ i.elim0, fun i ↦ i.elim0,
    fun _ h ↦ h.elim, fun x ↦ ?_⟩
  exact (ncard_le_ncard (subset_univ _)).trans (by simp)

variable {W : X → Set X} {K L J : Set X} {k l d : ℕ}

/-- Combining two refinements adds their bounds on multiplicity. -/
theorem Refines.concat (hk : Refines W K k) (hl : Refines W L l) (h : J ⊆ K ∪ L) :
    Refines W J (k + l) := by
  obtain ⟨m, T, r, ht, htr, htc, hto⟩ := hk
  obtain ⟨n, U, s, hu, hus, huc, huo⟩ := hl
  refine ⟨m + n, Fin.append T U, Fin.append r s, ?_, ?_, ?_, ?_⟩
  · refine Fin.addCases (fun i ↦ ?_) fun i ↦ ?_
    · rw [Fin.append_left]; exact ht i
    · rw [Fin.append_right]; exact hu i
  · refine Fin.addCases (fun i ↦ ?_) fun i ↦ ?_
    · rw [Fin.append_left, Fin.append_left]; exact htr i
    · rw [Fin.append_right, Fin.append_right]; exact hus i
  · intro x hx
    rcases h hx with hx | hx
    · obtain ⟨i, hi⟩ := htc x hx
      exact ⟨Fin.castAdd n i, by rwa [Fin.append_left]⟩
    · obtain ⟨i, hi⟩ := huc x hx
      exact ⟨Fin.natAdd m i, by rwa [Fin.append_right]⟩
  intro x
  have hs : {i | x ∈ Fin.append T U i} ⊆
      Fin.castAdd n '' {i | x ∈ T i} ∪ Fin.natAdd m '' {i | x ∈ U i} := by
    intro i
    refine Fin.addCases (fun j ↦ ?_) (fun j ↦ ?_) i
    · simp only [mem_ofPred_eq, Fin.append_left]
      exact fun hj ↦ Or.inl (mem_image_of_mem _ hj)
    · simp only [mem_ofPred_eq, Fin.append_right]
      exact fun hj ↦ Or.inr (mem_image_of_mem _ hj)
  exact (ncard_le_ncard hs).trans ((ncard_union_le _ _).trans
    (Nat.add_le_add ((ncard_image_le (toFinite _)).trans (hto x))
      ((ncard_image_le (toFinite _)).trans (huo x))))

/-- Enlarge each member by the complement of the closed set, then shrink
the resulting cover of the whole space and intersect with the original sets. -/
theorem Refines.of_closed (hd : CoveringDimLe X d) (hw : ∀ x, IsOpen (W x))
    (hk : IsClosed K) (s : Finset X) (hs : K ⊆ ⋃ x ∈ s, W x) : Refines W K (d + 1) := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · exact Refines.empty _ _
  let m := Fintype.card s
  let e : Fin m ≃ s := (Fintype.equivFin _).symm
  let V (i : Fin m) := W (e i) ∪ Kᶜ
  have hcov : (⋃ i, V i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ K
    · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hs hx)
      exact mem_iUnion.mpr ⟨e.symm ⟨y, hy⟩, Or.inl (by simpa using hxy)⟩
    obtain ⟨y, hy, _⟩ := mem_iUnion₂.mp (hs ha)
    exact mem_iUnion.mpr ⟨e.symm ⟨y, hy⟩, Or.inr hx⟩
  obtain ⟨T, ht, hsub, hfull, hord⟩ := hd m V
    (fun i ↦ (hw _).union hk.isOpen_compl) hcov
  refine ⟨m, fun i ↦ T i ∩ W (e i), fun i ↦ e i,
    fun i ↦ (ht i).inter (hw _), fun _ ↦ inter_subset_right, ?_, fun x ↦ ?_⟩
  · intro x hx
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hfull x
    exact ⟨i, hi, (hsub i hi).resolve_right (fun h ↦ h hx)⟩
  refine le_trans ?_ (hord x)
  exact ncard_le_ncard fun _ hi ↦ hi.1

end TopologyByExample.Escape
