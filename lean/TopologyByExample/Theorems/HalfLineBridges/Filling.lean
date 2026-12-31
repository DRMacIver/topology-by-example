/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Layers

/-!
# Filling finitely many gaps in a disjoint family

Add each missing point to one of the open sets by carving out
a closed neighbourhood that avoids everything already protected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Layers

variable {Y : Type} [TopologicalSpace Y] {m : ℕ} {U : Fin m → Set Y}

/-- Add V to the ith open set, deleting its closure from all old pieces. -/
def Layer.insert (L : Layer U) (i : Fin m) (V : Set Y) (hv : IsOpen V) (hs : V ⊆ U i) :
    Layer U where
  piece j := (L.piece j \ closure V) ∪ (if j = i then V else ∅)
  opened j := (L.opened j |>.sdiff isClosed_closure).union (by
    split
    · exact hv
    exact isOpen_empty)
  refines j := union_subset (sdiff_subset.trans (L.refines j)) (by
    split
    · subst j
      exact hs
    exact empty_subset _)
  separate := by
    intro j k y hj hk
    rcases hj with hj | hj <;> rcases hk with hk | hk
    · exact L.separate hj.1 hk.1
    · split at hk
      · exact (hj.2 (subset_closure hk)).elim
      contradiction
    · split at hj
      · exact (hk.2 (subset_closure hj)).elim
      contradiction
    split at hj
    · split at hk
      · simp_all
      contradiction
    contradiction

theorem fill [T1Space Y] {S E : Set Y} (hc : IsClosed S) (he : E.Finite)
    (hr : ∀ y ∈ E, RegularPoint y ∧ y ∉ S)
    (ho : ∀ i, IsOpen (U i)) (hu : (⋃ i, U i) = univ)
    {L : Layer U} (hl : L.Covers S) : ∃ L : Layer U, L.Covers (S ∪ E) := by
  induction E, he using Set.Finite.induction_on with
  | empty =>
    rw [union_empty]
    exact ⟨L, hl⟩
  | @insert a E hn he ih =>
    obtain ⟨M, hm⟩ := ih (fun y hy ↦ hr y (.inr hy))
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show a ∈ ⋃ i, U i by rw [hu]; exact mem_univ _)
    obtain ⟨ha, ha'⟩ := hr a (.inl rfl)
    have hne : a ∉ S ∪ E := fun h ↦ h.elim ha' hn
    obtain ⟨V, hv, hvc, hs⟩ := ha _
      (inter_mem ((ho i).mem_nhds hi) ((hc.union he.isClosed).isOpen_compl.mem_nhds hne))
    have hsub := (interior_subset (s := V)).trans (hs.trans inter_subset_left)
    refine ⟨M.insert i _ isOpen_interior hsub, ?_⟩
    intro y hy
    by_cases h : y = a
    · subst y
      refine ⟨i, .inr ?_⟩
      rw [ite_eq_left rfl]
      exact mem_interior_iff_mem_nhds.mpr hv
    have hy' : y ∈ S ∪ E := hy.imp_right fun he' ↦ he'.resolve_left h
    obtain ⟨j, hj⟩ := hm y hy'
    exact ⟨j, Or.inl ⟨hj, fun hh ↦ (hs (closure_minimal interior_subset hvc hh)).2 hy'⟩⟩

theorem combine {A B C : Set Y} (L M N : Layer U)
    (hl : L.Covers A) (hm : M.Covers B) (hn : N.Covers C) (hall : ∀ x, x ∈ A ∨ x ∈ B ∨ x ∈ C) :
    ∃ V : Fin m → Set Y, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧ (⋃ i, V i) = univ ∧
      ∀ x : Y, {i : Fin m | x ∈ V i}.ncard ≤ 2 + 1 := by
  refine ⟨fun i ↦ L.piece i ∪ M.piece i ∪ N.piece i,
    fun i ↦ ((L.opened i).union (M.opened i)).union (N.opened i),
    fun i ↦ union_subset (union_subset (L.refines i) (M.refines i)) (N.refines i), ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    rcases hall x with h | h | h
    · obtain ⟨i, hi⟩ := hl x h
      exact ⟨i, .inl (.inl hi)⟩
    · obtain ⟨i, hi⟩ := hm x h
      exact ⟨i, .inl (.inr hi)⟩
    obtain ⟨i, hi⟩ := hn x h
    exact ⟨i, .inr hi⟩
  intro x
  let F (K : Layer U) := {i | x ∈ K.piece i}
  change (F L ∪ F M ∪ F N).ncard ≤ 2 + 1
  exact (ncard_union_le _ _).trans (Nat.add_le_add
    ((ncard_union_le _ _).trans (Nat.add_le_add (L.order x) (M.order x))) (N.order x))

end Layers

end TopologyByExample.HalfLineBridges
