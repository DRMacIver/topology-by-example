/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ShrinkingLemma
import Mathlib.Data.Set.Card
import Mathlib.Order.Preorder.Finite
import Mathlib.Tactic.TypeStar

/-!
# Shrinking a cover indexed by a finite partially ordered set

For a continuous map from a normal space to a finite poset with lower topology,
shrink the inverse images of its principal opens while preserving the existence
of least labels. At each stage make all previous pairwise intersections admit
lower labels. A label has a stage number equal to the size of its upper set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.FinitePoset

variable {P K : Type*} [PartialOrder P] [Finite P] [TopologicalSpace K] [NormalSpace K]

private def Shrunk (g : K → P) :=
  {O : P → Set K // ∀ i, IsOpen (O i) ∧ closure (O i) ⊆ {z | g z ≤ i}}

private theorem enlarge {g : K → P} (ho : ∀ i, IsOpen {z | g z ≤ i}) (A : Shrunk g) :
    ∃ B : Shrunk g, A.val ≤ B.val ∧
      ∀ i j, ∀ z ∈ A.val i ∩ A.val j, ∃ k, k ≤ i ∧ k ≤ j ∧ z ∈ B.val k := by
  let V (i j k : P) := {z | g z ≤ k ∧ k ≤ i ∧ k ≤ j}
  have hV (i j k : P) : IsOpen (V i j k) := by
    by_cases h : k ≤ i ∧ k ≤ j
    · simpa [V, h.1, h.2] using ho k
    simp [V, h]
  have hsub (i j : P) : closure (A.val i) ∩ closure (A.val j) ⊆ ⋃ k, V i j k :=
    fun z hz ↦ mem_iUnion.mpr ⟨g z, le_rfl, (A.property i).2 hz.1, (A.property j).2 hz.2⟩
  choose W hw hw' hw'' using fun i j ↦ exists_subset_iUnion_closure_subset
    (isClosed_closure.inter isClosed_closure) (hV i j) (fun _ _ ↦ toFinite _) (hsub i j)
  let B (k : P) := A.val k ∪ ⋃ i, ⋃ j, W i j k
  have hb (k : P) : IsOpen (B k) ∧ closure (B k) ⊆ {z | g z ≤ k} := by
    refine ⟨(A.property k).1.union (isOpen_iUnion fun i ↦ isOpen_iUnion fun j ↦ hw' i j k), ?_⟩
    have hclosed : IsClosed (closure (A.val k) ∪ ⋃ i, ⋃ j, closure (W i j k)) :=
      isClosed_closure.union (isClosed_iUnion_of_finite fun _ ↦
        isClosed_iUnion_of_finite fun _ ↦ isClosed_closure)
    refine (closure_minimal (union_subset_union subset_closure (iUnion_mono fun _ ↦
      iUnion_mono fun _ ↦ subset_closure)) hclosed).trans ?_
    exact union_subset (A.property k).2 (iUnion_subset fun i ↦ iUnion_subset fun j ↦
      fun _ hz ↦ (hw'' i j k hz).1)
  refine ⟨⟨B, hb⟩, fun _ ↦ subset_union_left, fun i j z hz ↦ ?_⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hw i j ⟨subset_closure hz.1, subset_closure hz.2⟩)
  exact ⟨k, (hw'' i j k (subset_closure hk)).2.1, (hw'' i j k (subset_closure hk)).2.2,
    Or.inr (mem_iUnion₂.mpr ⟨i, j, hk⟩)⟩

/-- Labels with open principal inverse images admit an open shrinking in which
every point still has a least label. -/
theorem shrink_lower {g : K → P} (ho : ∀ i, IsOpen {z | g z ≤ i}) :
    ∃ (O : P → Set K) (h : K → P),
      (∀ i, IsOpen (O i) ∧ closure (O i) ⊆ {z | g z ≤ i}) ∧
      ∀ z, z ∈ O (h z) ∧ ∀ i, z ∈ O i → h z ≤ i := by
  obtain ⟨A, ha, ha', ha''⟩ := exists_iUnion_eq_closure_subset ho (fun _ ↦ toFinite _)
    (eq_univ_of_forall fun z ↦ mem_iUnion.mpr ⟨g z, le_rfl⟩)
  let start : Shrunk g := ⟨A, fun i ↦ ⟨ha' i, ha'' i⟩⟩
  choose T hle hnext using enlarge ho
  let u (n : ℕ) := T^[n] start
  have hsucc (n : ℕ) : u (n + 1) = T (u n) := Function.iterate_succ_apply' _ _ _
  have hm : Monotone (fun n ↦ (u n).val) := by
    refine monotone_nat_of_le_succ fun n ↦ ?_
    rw [hsucc]
    exact hle _
  let r (i : P) := (Ici i).ncard
  have hr {i j : P} (h : i < j) : r j < r i :=
    ncard_lt_ncard ⟨Ici_subset_Ici.mpr h.le, fun h' ↦
      h.not_ge (h' (mem_Ici.mpr le_rfl))⟩ (toFinite _)
  let O (i : P) := (u (r i)).val i
  have hl (z : K) : ∃ i, z ∈ O i ∧ ∀ j, z ∈ O j → i ≤ j := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (ha.ge (mem_univ z))
    obtain ⟨a, ha, hmin⟩ := (toFinite {i | z ∈ O i}).exists_minimal
      ⟨i, hm (Nat.zero_le (r i)) i hi⟩
    refine ⟨a, ha, fun b hb ↦ ?_⟩
    by_cases hab : a ≤ b
    · exact hab
    have hba : ¬ b ≤ a := fun h ↦ hab (hmin hb h)
    let n := max (r a) (r b)
    obtain ⟨k, hka, hkb, hk⟩ := hnext (u n) a b z
      ⟨hm (le_max_left _ _) a ha, hm (le_max_right _ _) b hb⟩
    have hlt : k < a := lt_of_le_not_ge hka fun h ↦ hab (h.trans hkb)
    have hlt' : k < b := lt_of_le_not_ge hkb fun h ↦ hba (h.trans hka)
    have hn : n + 1 ≤ r k := Nat.succ_le_iff.mpr (max_lt (hr hlt) (hr hlt'))
    rw [← hsucc] at hk
    exact (hlt.not_ge (hmin (hm hn k hk) hka)).elim
  choose h hh using hl
  exact ⟨O, h, fun i ↦ (u (r i)).property i, hh⟩

end TopologyByExample.FinitePoset
