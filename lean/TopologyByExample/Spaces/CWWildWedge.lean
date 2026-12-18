/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.CompletePartialOrder
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWComplexExclusionsBase
import Mathlib.Tactic.Lemma

/-!
# Wedges of compact CW-complexes

In the wedge at two vertices, keep all cells except the second copy of the
shared vertex. A cell on the second side whose boundary contains that vertex
can use its representative on the first side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function Metric Filter

namespace TopologyByExample.Wild

open WedgeAt CWComplexes

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]


private def liftChart {A B : Type} {n : ℕ} (i : A → B) (r : B → A) (h : LeftInverse r i)
    (e : PartialEquiv (Fin n → ℝ) A) : PartialEquiv (Fin n → ℝ) B where
  toFun v := i (e v)
  invFun z := e.symm (r z)
  source := e.source
  target := i '' e.target
  map_source' _ hv := ⟨_, e.map_source hv, rfl⟩
  map_target' := by
    rintro _ ⟨x, hx, rfl⟩
    rw [h x]
    exact e.map_target hx
  left_inv' := by intro v hv; rw [h]; exact e.left_inv hv
  right_inv' := by
    rintro _ ⟨x, hx, rfl⟩
    rw [h x, e.right_inv hx]

variable (a : CWComplex (univ : Set X)) (b : CWComplex (univ : Set Y))
  (u : a.cell 0) (v : b.cell 0)

private abbrev cellsW (n : ℕ) :=
  a.cell n ⊕ {i : b.cell n // (⟨n, i⟩ : Σ k, b.cell k) ≠ ⟨0, v⟩}

private abbrev W := WedgeAt X Y (a.map 0 u 0) (b.map 0 v 0)

private def chartW (n : ℕ) : cellsW a b v n → PartialEquiv (Fin n → ℝ) (W a b u v)
  | .inl i => liftChart inl retractLeft retractLeft_inl (a.map n i)
  | .inr i => liftChart inr retractRight retractRight_inr (b.map n i.val)

private lemma lift_right (n : ℕ) (j : b.cell n) (w : Fin n → ℝ)
    (hw : w ∈ closedBall 0 1) :
    ∃ k, (inr (b.map n j w) : W a b u v) ∈ chartW a b u v n k '' closedBall 0 1 := by
  by_cases h : (⟨n, j⟩ : Σ k, b.cell k) = ⟨0, v⟩
  · cases h
    refine ⟨.inl u, 0, by simp, ?_⟩
    change (inl (a.map 0 u 0) : W a b u v) = inr (b.map 0 _ w)
    rw [Subsingleton.elim w 0]
    exact inl_eq_inr_iff.mpr ⟨rfl, rfl⟩
  exact ⟨.inr ⟨j, h⟩, w, hw, rfl⟩

private lemma chartW_disjoint (n : ℕ) (i : a.cell n) (m : ℕ)
    (j : {i : b.cell m // (⟨m, i⟩ : Σ k, b.cell k) ≠ ⟨0, v⟩}) :
    Disjoint (chartW a b u v n (.inl i) '' ball 0 1)
      (chartW a b u v m (.inr j) '' ball 0 1) := by
  apply Set.disjoint_left.mpr
  rintro _ ⟨_, _, rfl⟩ ⟨w, hw, he⟩
  have h : b.map m j.val w = b.map 0 v 0 := (inl_eq_inr_iff.mp he.symm).2
  have hd := b.pairwiseDisjoint' (mem_univ _) (mem_univ _) j.property
  exact Set.disjoint_left.mp hd ⟨w, hw, h⟩ ⟨0, by simp, rfl⟩

/-- The wedge construction retains every vertex on the left. -/
theorem wedge_marked [T2Space X] [T2Space Y] [CompactSpace X] [CompactSpace Y] :
    ∃ c : CWComplex (univ : Set (WedgeAt X Y (a.map 0 u 0) (b.map 0 v 0))),
      ∀ i, ∃ j, c.map 0 j 0 = inl (a.map 0 i 0) := by
  let := a
  let := b
  have fa : CWComplex.Finite (univ : Set X) := cw_compact_finiteCells
  have fb : CWComplex.Finite (univ : Set Y) := cw_compact_finiteCells
  refine ⟨CWComplex.mkFinite univ (cellsW a b v) (chartW a b u v) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_,
    fun i ↦ ⟨.inl i, rfl⟩⟩
  · filter_upwards [fa.eventually_isEmpty_cell, fb.eventually_isEmpty_cell] with n h k
    exact ⟨fun z ↦ z.elim (fun i ↦ h.false i) (fun i ↦ k.false i.val)⟩
  · intro n
    have : _root_.Finite (a.cell n) := fa.finite_cell n
    have : _root_.Finite (b.cell n) := fb.finite_cell n
    infer_instance
  · rintro n (i | i)
    · exact a.source_eq n i
    · exact b.source_eq n i.val
  · rintro n (i | i)
    · exact continuous_inl.comp_continuousOn (a.continuousOn n i)
    · exact continuous_inr.comp_continuousOn (b.continuousOn n i.val)
  · rintro n (i | i)
    · refine (a.continuousOn_symm n i).comp continuous_retractLeft.continuousOn ?_
      rintro _ ⟨x, hx, rfl⟩
      rwa [retractLeft_inl]
    · refine (b.continuousOn_symm n i.val).comp continuous_retractRight.continuousOn ?_
      rintro _ ⟨y, hy, rfl⟩
      rwa [retractRight_inr]
  · rintro ⟨n, i | i⟩ _ ⟨m, j | j⟩ _ hne
    · have h : (⟨n, i⟩ : Σ k, a.cell k) ≠ ⟨m, j⟩ := by
        intro h
        cases h
        exact hne rfl
      have hd := a.pairwiseDisjoint' (mem_univ _) (mem_univ _) h
      apply Set.disjoint_left.mpr
      rintro _ ⟨z, hz, rfl⟩ ⟨w, hw, he⟩
      exact Set.disjoint_left.mp hd ⟨z, hz, rfl⟩ ⟨w, hw, inl_injective he⟩
    · exact chartW_disjoint a b u v n i m j
    · exact (chartW_disjoint a b u v m j n i).symm
    · have h : (⟨n, i.val⟩ : Σ k, b.cell k) ≠ ⟨m, j.val⟩ := by
        intro h
        rcases i with ⟨i, hi⟩
        rcases j with ⟨j, hj⟩
        cases h
        exact hne rfl
      have hd := b.pairwiseDisjoint' (mem_univ _) (mem_univ _) h
      apply Set.disjoint_left.mpr
      rintro _ ⟨z, hz, rfl⟩ ⟨w, hw, he⟩
      exact Set.disjoint_left.mp hd ⟨z, hz, rfl⟩ ⟨w, hw, inr_injective he⟩
  · rintro n (i | i) w hw
    · obtain ⟨K, hk⟩ := a.mapsTo' n i
      have hm := hk hw
      simp only [mem_iUnion, exists_prop] at hm ⊢
      obtain ⟨m, hm, j, _, z, hz, he⟩ := hm
      exact ⟨m, hm, .inl j, z, hz, congrArg inl he⟩
    · obtain ⟨K, hk⟩ := b.mapsTo' n i.val
      have hm := hk hw
      simp only [mem_iUnion, exists_prop] at hm ⊢
      obtain ⟨m, hm, j, _, z, hz, he⟩ := hm
      obtain ⟨k, hk⟩ := lift_right a b u v m j z hz
      rw [he] at hk
      exact ⟨m, hm, k, hk⟩
  · refine eq_univ_of_forall fun z ↦ ?_
    have hz : z ∈ range inl ∪ range inr := by
      rw [WedgeAt.range_inl_union_range_inr]; trivial
    simp only [mem_iUnion]
    rcases hz with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · have hx := mem_univ x
      rw [← a.union'] at hx
      simp only [mem_iUnion] at hx
      obtain ⟨n, i, w, hw, he⟩ := hx
      exact ⟨n, .inl i, w, hw, congrArg inl he⟩
    · have hy := mem_univ y
      rw [← b.union'] at hy
      simp only [mem_iUnion] at hy
      obtain ⟨n, i, w, hw, rfl⟩ := hy
      exact ⟨n, lift_right a b u v n i w hw⟩

/-- The wedge of two compact CW-complexes at vertices is a CW-complex. -/
theorem wedge_cw [T2Space X] [T2Space Y] [CompactSpace X] [CompactSpace Y] :
    CWComplexSpace (WedgeAt X Y (a.map 0 u 0) (b.map 0 v 0)) :=
  ⟨(t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩,
    ⟨(wedge_marked a b u v).choose⟩⟩

end TopologyByExample.Wild
