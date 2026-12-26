/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.JoinRaise
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.OpenProblems.Resolved.SmallInd
import TopologyByExample.OpenProblems.Resolved.Decomposition
import TopologyByExample.OpenProblems.Resolved.TrLDim
import TopologyByExample.OpenProblems.Resolved.TopologicalGroups
import TopologyByExample.OpenProblems.Resolved.Splits
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import Mathlib.Tactic

/-!
# Dimensions in which a space stops being an absolute extensor

The product of a compact metrizable space with the interval has dimension at most one more than the
space, so cubes are finite-dimensional. If a compact subset of a cube is an absolute extensor for
all finite-dimensional compact metrizable spaces, then it is contractible. So a noncontractible
space has a largest dimension in which it is an absolute extensor.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.JoinRaise

open QagtPartQ1 ClosedUnions NbhdExtensor GeneralPosition Solutions.TbeOp1242 SmallInd
  TierS.Op0081

theorem cut_univ_iff_small {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
    {k : ℕ} : Cut (k + 1) (univ : Set X) ↔ SmallInductiveDimLe k X :=
  (cut_iff_small isClosed_univ).trans (smallInductiveDimLe_congr (Homeomorph.Set.univ X))

/-- The product with the interval. -/
theorem small_prod_interval {k : ℕ} : ∀ {X : Type} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X], SmallInductiveDimLe k X → SmallInductiveDimLe (k + 1) (X × I) := by
  have hI : SmallInductiveDimLe 1 I :=
    Decomposition.coveringDimLe_iff_small.1 CircleExtensor.coveringDimLe_interval
  induction k with
  | zero =>
    intro X _ _ _ hX
    rintro ⟨x, t⟩ U hU hx
    obtain ⟨A, B, hA, hB, hxA, htB, hAB⟩ := isOpen_prod_iff.1 hU x t hx
    obtain ⟨V, hV, hxV, hVA, hfV⟩ := hX x A hA hxA
    obtain ⟨W, hW, htW, hWB, hfW⟩ := hI t B hB htB
    refine ⟨V ×ˢ W, hV.prod hW, ⟨hxV, htW⟩, (prod_mono hVA hWB).trans hAB, ?_⟩
    rw [frontier_prod_eq, hfV, empty_prod, union_empty]
    exact of_subset_prod (Subset.refl _) (mono_set (subset_univ _)
      ((smallInductiveDimLe_congr (Homeomorph.Set.univ X)).2 hX)) hfW
  | succ k ih =>
    intro X _ _ _ hX
    rintro ⟨x, t⟩ U hU hx
    obtain ⟨A, B, hA, hB, hxA, htB, hAB⟩ := isOpen_prod_iff.1 hU x t hx
    obtain ⟨V, hV, hxV, hVA, hfV⟩ := hX x A hA hxA
    obtain ⟨W, hW, htW, hWB, hfW⟩ := hI t B hB htB
    refine ⟨V ×ˢ W, hV.prod hW, ⟨hxV, htW⟩, (prod_mono hVA hWB).trans hAB, ?_⟩
    have hc₁ : IsClosed (closure V ×ˢ frontier W) := isClosed_closure.prod isClosed_frontier
    have hc₂ : IsClosed (frontier V ×ˢ closure W) := isClosed_frontier.prod isClosed_closure
    rw [← cut_iff_small isClosed_frontier, frontier_prod_eq]
    refine cut_union hc₁ hc₂ ((cut_iff_small hc₁).2 ?_) ((cut_iff_small hc₂).2 ?_)
    · let f : (closure V ×ˢ frontier W : Set (X × I)) → frontier W × X :=
        fun z ↦ (⟨z.val.2, z.property.2⟩, z.val.1)
      have hf : IsEmbedding f := by
        refine IsEmbedding.of_comp (g := fun p : frontier W × X ↦ (p.2, p.1.val)) (by fun_prop)
          (by fun_prop) ?_
        exact IsEmbedding.subtypeVal
      exact smallInductiveDimLe_of_embedding hf (prod_of_zero hfW hX)
    · have : CompactSpace (frontier V) :=
        isCompact_iff_compactSpace.1 isClosed_frontier.isCompact
      let f : (frontier V ×ˢ closure W : Set (X × I)) → frontier V × I :=
        fun z ↦ (⟨z.val.1, z.property.1⟩, z.val.2)
      have hf : IsEmbedding f := by
        refine IsEmbedding.of_comp (g := Prod.map Subtype.val id) (by fun_prop) (by fun_prop) ?_
        exact IsEmbedding.subtypeVal
      exact smallInductiveDimLe_of_embedding hf (ih hfV)

theorem cut_prod_interval {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
    {k : ℕ} (h : Cut (k + 1) (univ : Set X)) : Cut (k + 2) (univ : Set (X × I)) :=
  cut_univ_iff_small.2 (small_prod_interval (cut_univ_iff_small.1 h))

theorem small_cube (n : ℕ) : SmallInductiveDimLe n (Fin n → I) := by
  induction n with
  | zero => exact fun x U hU hx ↦ ⟨univ, isOpen_univ, mem_univ x,
      fun y _ ↦ Subsingleton.elim x y ▸ hx, frontier_univ⟩
  | succ n ih =>
    let f : (Fin (n + 1) → I) → (Fin n → I) × I := fun x ↦ (fun i ↦ x i.succ, x 0)
    have hf : Continuous f := by fun_prop
    refine smallInductiveDimLe_of_embedding (hf.isClosedEmbedding fun x y h ↦ ?_).isEmbedding
      (small_prod_interval ih)
    funext i
    refine Fin.cases (congrArg Prod.snd h) (fun i ↦ ?_) i
    exact congrFun (congrArg Prod.fst h) i

/-- Compact subsets of cubes which are absolute extensors in all dimensions are contractible. -/
theorem contractible_of_ext {M : Type} [TopologicalSpace M] [CompactSpace M] [Nonempty M] {n : ℕ}
    {e : M → Fin n → I} (he : IsClosedEmbedding e) (h : ∀ j, Ext j M) : IsContractibleSpace M := by
  classical
  have : MetrizableSpace M := he.isEmbedding.metrizableSpace
  have hd : Cut (n + 2) (univ : Set (M × I)) := cut_prod_interval
    (cut_univ_iff_small.2 (smallInductiveDimLe_of_embedding he.isEmbedding (small_cube n)))
  let x₀ := Classical.arbitrary M
  have h0 : IsClosed (univ ×ˢ {0} : Set (M × I)) := isClosed_univ.prod isClosed_singleton
  have h1 : IsClosed (univ ×ˢ {1} : Set (M × I)) := isClosed_univ.prod isClosed_singleton
  let f : M × I → M := fun p ↦ if p.2 = 0 then p.1 else x₀
  have hf0 : ∀ x, f (x, 0) = x := fun x ↦ ite_eq_left rfl
  have hf1 : ∀ x, f (x, 1) = x₀ := fun x ↦ ite_eq_right one_ne_zero
  have hf : ContinuousOn f (univ ×ˢ {0} ∪ univ ×ˢ {1}) := by
    refine ContinuousOn.union_of_isClosed (continuous_fst.continuousOn.congr ?_)
      ((continuousOn_const (c := x₀)).congr ?_) h0 h1
    · exact fun p hp ↦ ite_eq_left hp.2
    · exact fun p hp ↦ ite_eq_right fun h ↦ zero_ne_one (h.symm.trans hp.2)
  obtain ⟨H, hH, hHf⟩ := h _ (M × I) hd _ (h0.union h1) (fun p ↦ f p.val)
    (continuousOn_iff_continuous_domRestrict.1 hf)
  exact ⟨x₀, H, hH, fun x ↦ (hHf ⟨(x, 0), Or.inl ⟨mem_univ _, rfl⟩⟩).trans (hf0 x),
    fun x ↦ (hHf ⟨(x, 1), Or.inr ⟨mem_univ _, rfl⟩⟩).trans (hf1 x)⟩

/-- The largest dimension. -/
theorem exists_threshold {M : Type} [TopologicalSpace M] [Nonempty M] (hM : NbhdExt M)
    (h : ¬ ∀ j, Ext j M) : ∃ j, Ext (j + 1) M ∧ ¬ Ext (j + 2) M := by
  classical
  push Not at h
  have h1 := Nat.find_spec h
  have h2 : Nat.find h ≠ 0 := fun h0 ↦ by
    rw [h0] at h1
    refine h1 fun X _ _ _ hX F _ f _ ↦ ?_
    have : IsEmpty X := univ_eq_empty_iff.1 hX
    exact ⟨isEmptyElim, continuous_of_const isEmptyElim, fun x ↦ isEmptyElim x.val⟩
  have h3 : Nat.find h ≠ 1 := fun h0 ↦ by
    rw [h0] at h1
    exact h1 (ext_one hM)
  obtain ⟨j, hj⟩ : ∃ j, Nat.find h = j + 2 := ⟨Nat.find h - 2, by omega⟩
  refine ⟨j, not_not.1 (Nat.find_min h (by omega)), hj ▸ h1⟩

/-- A space for which an absolute extensor fails. -/
theorem exists_not_isAbsExtensor {M : Type} [TopologicalSpace M] {j : ℕ} (h : ¬ Ext j M) :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : CompactSpace X) (_ : MetrizableSpace X),
      Cut j (univ : Set X) ∧ ¬ IsAbsExtensor X M := by
  by_contra! hcon
  exact h fun X tX cX mX hX ↦ hcon X tX cX mX hX

end TopologyByExample.OpenProblems.Resolved.JoinRaise
