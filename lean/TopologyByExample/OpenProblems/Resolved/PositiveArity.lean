/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.NonemptyClosedFamilies
import all TopologyByExample.OpenProblems.Resolved.WeakCClosedFamilies
import TopologyByExample.OpenProblems.Resolved.CwnRefine
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer049
import TopologyByExample.Theorems.NormalDimension
import TopologyByExample.Theorems.SparseTwin002
import Mathlib.Tactic.Choose

/-!
# One binary test per nonempty discrete closed system

First give a discrete family of closed sets pairwise disjoint open
neighbourhoods. Separate the union of the closed sets from the exterior
of the neighbourhoods by two disjoint open sets U and V. Intersect U
with each neighbourhood and add V to one of the resulting open sets.
The family remains disjoint and expands the original closed sets.
It covers U ∪ V. The last step uses a member of the family, which is
why nonemptiness at every index matters.

The proof uses Deklan Webster's discrete-family and paracompactness
lemmas from `WeakCClosedFamilies` and the library's `CoverTests` comparison
of the definitions of weak infinite dimension.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PositiveArity

open Opit2Ch57To70 NonemptyClosedFamilies CoverTests

variable {X : Type} [TopologicalSpace X]

/-- A pair of disjoint closed sets whose disjoint open expansions
always lift to expansions of the family covering at least as much. -/
def Test (F : Set (Set X)) (A B : Set X) : Prop :=
  IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
    ∀ U V, IsOpen U → IsOpen V → Disjoint U V → A ⊆ U → B ⊆ V →
      ∃ O : Set X → Set X, ((∀ C ∈ F, IsOpen (O C) ∧ C ⊆ O C) ∧ F.PairwiseDisjoint O) ∧
        U ∪ V ⊆ ⋃ C ∈ F, O C

/-- Reduce one nonempty discrete closed family to two closed sets. -/
theorem test (h : IsCollectionwiseNormal X) {F : Set (Set X)} (hne : F.Nonempty)
    (hc : ∀ C ∈ F, IsClosed C)
    (hd : OpenProblems.IsDiscreteFamily (fun C : F ↦ C.val)) : ∃ A B, Test F A B := by
  classical
  obtain ⟨D, hD⟩ := hne
  obtain ⟨W, hw, hdis⟩ := h F Subtype.val (fun C ↦ hc _ C.property) hd
  have hd' : TopologyByExample.IsDiscreteFamily (fun C : F ↦ C.val) := hd
  have ha : IsClosed (⋃ C : F, C.val) :=
    hd'.locallyFinite.isClosed_iUnion fun C ↦ hc _ C.property
  have hb : IsOpen (⋃ C, W C) := isOpen_iUnion fun C ↦ (hw C).1
  have hs : (⋃ C : F, C.val) ⊆ ⋃ C, W C := iUnion_mono fun C ↦ (hw C).2
  refine ⟨_, _, ha, hb.isClosed_compl, disjoint_left.mpr fun x hx hy ↦ hy (hs hx),
    fun U V hu hv huv hau hbv ↦ ?_⟩
  let O (C : Set X) := (⋃ hc : C ∈ F, U ∩ W ⟨C, hc⟩) ∪ (⋃ _ : C = D, V)
  refine ⟨O, ⟨fun C hC ↦ ?_, fun C hC E hE hne ↦ ?_⟩, ?_⟩
  · refine ⟨(isOpen_iUnion fun hC ↦ hu.inter (hw ⟨C, hC⟩).1).union
      (isOpen_iUnion fun _ ↦ hv), fun x hx ↦ Or.inl ?_⟩
    exact mem_iUnion.mpr ⟨hC, hau (mem_iUnion.mpr ⟨⟨C, hC⟩, hx⟩), (hw ⟨C, hC⟩).2 hx⟩
  · apply disjoint_left.mpr
    rintro x (hx | hx) (hy | hy)
    · obtain ⟨h₁, _, h₁'⟩ := mem_iUnion.mp hx
      obtain ⟨h₂, _, h₂'⟩ := mem_iUnion.mp hy
      exact disjoint_left.mp (hdis (show (⟨C, h₁⟩ : F) ≠ ⟨E, h₂⟩ from
        fun he ↦ hne (congrArg Subtype.val he))) h₁' h₂'
    · exact disjoint_left.mp huv (mem_iUnion.mp hx).choose_spec.1 (mem_iUnion.mp hy).choose_spec
    · exact disjoint_left.mp huv (mem_iUnion.mp hy).choose_spec.1 (mem_iUnion.mp hx).choose_spec
    · exact hne ((mem_iUnion.mp hx).choose.trans (mem_iUnion.mp hy).choose.symm)
  · rintro x (hx | hx)
    · have hh : x ∈ ⋃ C, W C := by
        by_contra hnot
        exact disjoint_left.mp huv hx (hbv hnot)
      obtain ⟨C, hC⟩ := mem_iUnion.mp hh
      exact mem_iUnion₂.mpr ⟨C.val, C.property, Or.inl (mem_iUnion.mpr ⟨C.property, hx, hC⟩)⟩
    · exact mem_iUnion₂.mpr ⟨D, hD, Or.inr (mem_iUnion.mpr ⟨rfl, hx⟩)⟩

/-- Apply a single pair per index without repeating any family. -/
theorem weakC_of_wid [T1Space X] (hc : IsCollectionwiseNormal X)
    (hw : IsWeaklyInfiniteDimensional X) : WeakC X := by
  refine ⟨hc, inferInstance, fun Φ hΦ hess ↦ ?_⟩
  choose A B ht using fun n ↦ test hc (hΦ n).1 (hΦ n).2.1 (hΦ n).2.2
  obtain ⟨U, V, huv, hcov⟩ := hw A B fun n ↦
    ⟨(ht n).1, (ht n).2.1, (ht n).2.2.1⟩
  choose O ho hs using fun n ↦ (ht n).2.2.2 (U n) (V n) (huv n).1 (huv n).2.1
    (huv n).2.2.1 (huv n).2.2.2.1 (huv n).2.2.2.2
  refine hess.2 ⟨O, ho, eq_univ_of_forall fun x ↦ ?_⟩
  by_contra hn
  exact eq_empty_iff_forall_notMem.mp hcov x (mem_iInter.mpr fun n h ↦
    hn (mem_iUnion.mpr ⟨n, hs n h⟩))

/-- A finite disjoint family of closed sets is discrete. -/
theorem weakM_of_weakC (m : ℕ) (h : WeakC X) : WeakMC m X := by
  refine ⟨CwnRefine.normalSpace h.1, h.2.1, fun Φ hΦ ↦ h.2.2 Φ fun n ↦ ?_⟩
  exact ⟨(hΦ n).1, (hΦ n).2.1, WeakCClosedFamilies.discrete_finite
    (hΦ n).2.2.2.1 (hΦ n).2.1 (hΦ n).2.2.1⟩

/-- Binary closed families already test weak infinite dimension. -/
theorem wid_of_weakM {m : ℕ} (hm : 2 ≤ m) (h : WeakMC m X) :
    IsWeaklyInfiniteDimensional X := by
  classical
  intro A B hab
  let Φ (n : ℕ) : Set (Set X) := {A n, B n}
  have hn (n) : (Φ n).Nonempty := ⟨A n, mem_insert _ _⟩
  have hΦ (n) : (Φ n).Nonempty ∧ (∀ F ∈ Φ n, IsClosed F) ∧
      (Φ n).PairwiseDisjoint id ∧ (Φ n).Finite ∧ (Φ n).ncard ≤ m := by
    refine ⟨hn n, by simp [Φ, (hab n).1, (hab n).2.1], ?_,
      (finite_singleton _).insert _, ?_⟩
    · intro C hc D hd hne
      simp only [Φ, mem_insert_iff, mem_singleton_iff] at hc hd
      rcases hc with rfl | rfl <;> rcases hd with rfl | rfl
      · exact (hne rfl).elim
      · exact (hab n).2.2
      · exact (hab n).2.2.symm
      · exact (hne rfl).elim
    · by_cases he : A n = B n
      · simpa [Φ, he] using (show 1 ≤ m from le_trans (by decide) hm)
      · simpa only [Φ, ncard_pair he] using hm
  obtain ⟨O, ho, hcov⟩ := Classical.byContradiction fun hn' ↦
    h.2.2 Φ hΦ ⟨⟨0, hn 0⟩, hn'⟩
  let V (n : ℕ) := if A n = B n then ∅ else O n (B n)
  refine ⟨fun n ↦ O n (A n), V, fun n ↦ ?_, eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  · have ha : A n ∈ Φ n := mem_insert _ _
    have hb : B n ∈ Φ n := mem_insert_of_mem _ (mem_singleton _)
    obtain ⟨hu, hs⟩ := (ho n).1 (A n) ha
    by_cases he : A n = B n
    · rw [show V n = ∅ from ite_eq_left he]
      exact ⟨hu, isOpen_empty, disjoint_empty _, hs, fun y hy ↦
        (disjoint_left.mp (hab n).2.2 (he.symm ▸ hy) hy).elim⟩
    · rw [show V n = O n (B n) from ite_eq_right he]
      exact ⟨hu, ((ho n).1 _ hb).1, (ho n).2 ha hb he, hs, ((ho n).1 _ hb).2⟩
  · obtain ⟨n, hn'⟩ := mem_iUnion.mp (hcov.symm.subset (mem_univ x))
    obtain ⟨C, hC, hy⟩ := mem_iUnion₂.mp hn'
    apply mem_iInter.mp hx n
    rcases (show C = A n ∨ C = B n from hC) with rfl | rfl
    · exact Or.inl hy
    by_cases he : A n = B n
    · exact Or.inl (show x ∈ O n (A n) by rw [he]; exact hy)
    · exact Or.inr (by rw [show V n = O n (B n) from ite_eq_right he]; exact hy)

/-- The positive-arity conditions coincide on paracompact Hausdorff spaces. -/
theorem weakC_iff [ParacompactSpace X] [T2Space X] :
    WeakC X ↔ IsWeaklyInfiniteDimensional X :=
  ⟨fun h ↦ wid_of_weakM le_rfl (weakM_of_weakC 2 h), weakC_of_wid WeakCClosedFamilies.cwn⟩

/-- Every fixed bound at least two gives the same test. -/
theorem weakM_iff [ParacompactSpace X] [T2Space X] {m : ℕ} (hm : 2 ≤ m) :
    WeakMC m X ↔ IsWeaklyInfiniteDimensional X :=
  ⟨wid_of_weakM hm, fun h ↦ weakM_of_weakC m (weakC_iff.mpr h)⟩

/-- TBE-OP-11582. Finite dimension supplies the binary partitions. -/
theorem op11582 : NonemptyClosedFamilies.finiteDimension := by
  rintro X t hc ht ⟨n, hn⟩
  have : NormalSpace X := CwnRefine.normalSpace hc
  have : FiniteDimensionalSpace X := ⟨n, DimBasic.coveringDimLe_iff.mp hn⟩
  exact weakC_of_wid hc (weak_iff_weaklyInfiniteDimensionalSpace.mpr
    PolishSpaces.weaklyInfiniteDimensional_of_normal_finiteDimensional)

end TopologyByExample.OpenProblems.Resolved.PositiveArity
