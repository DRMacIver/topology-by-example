/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.TinyBundle008
public import TopologyByExample.OpenProblems.Resolved.LinkedFaces
import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
import TopologyByExample.Theorems.LightDimension
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.Decomposition
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Tactic

/-!
# Sets with nested subcontinua in the cube

Let `Z` be a closed subset of the three-dimensional cube such that of two subcontinua of `Z` which
meet one contains the other. Then `Z` contains no segment, and so the projection of `Z` to the
square is a light map. Therefore the covering dimension of `Z` is at most two, and the interior of
`Z` is empty. If every point of the cube outside `Z` is joined to the bottom or the top of the
cube in the complement of `Z`, then the complement in the space of every closed subset of `Z` is
connected.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.DrilledSeparators

/-- Of two subcontinua of the set which meet one contains the other. -/
@[expose] def Nested (Z : Set Cube) : Prop :=
  ∀ K L : Set Cube, K ⊆ Z → L ⊆ Z → IsCompact K → IsCompact L → IsPreconnected K →
    IsPreconnected L → (K ∩ L).Nonempty → K ⊆ L ∨ L ⊆ K

/-- A set with nested subcontinua contains no vertical segment. -/
theorem Nested.not_segment {Z : Set Cube} (hZ : Nested Z) (x : Cube) {a b : unitInterval}
    (hab : a < b) : ¬ ∀ t ∈ Icc a b, Function.update x 2 t ∈ Z := by
  intro h
  obtain ⟨p, hap, hpb⟩ := exists_between hab
  obtain ⟨q, hpq, hqb⟩ := exists_between hpb
  have hc : Continuous fun t : unitInterval ↦ Function.update x 2 t := by fun_prop
  have hi : Function.Injective fun t : unitInterval ↦ Function.update x 2 t :=
    Function.update_injective x 2
  rcases hZ ((fun t ↦ Function.update x 2 t) '' Icc a q)
    ((fun t ↦ Function.update x 2 t) '' Icc p b)
    (image_subset_iff.2 fun t ht ↦ h t ⟨ht.1, ht.2.trans hqb.le⟩)
    (image_subset_iff.2 fun t ht ↦ h t ⟨hap.le.trans ht.1, ht.2⟩)
    (isCompact_Icc.image hc) (isCompact_Icc.image hc)
    (isPreconnected_Icc.image _ hc.continuousOn) (isPreconnected_Icc.image _ hc.continuousOn)
    ⟨_, ⟨p, ⟨hap.le, hpq.le⟩, rfl⟩, ⟨p, ⟨le_rfl, hpb.le⟩, rfl⟩⟩ with h1 | h1
  · rw [image_subset_image_iff hi] at h1
    exact not_le.2 hap (h1 ⟨le_rfl, (hap.trans hpq).le⟩).1
  · rw [image_subset_image_iff hi] at h1
    exact not_le.2 hqb (h1 ⟨hpb.le, le_rfl⟩).2

/-- The complement of a set with nested subcontinua is dense. -/
theorem Nested.dense_compl {Z : Set Cube} (hZ : Nested Z) : Dense Zᶜ := by
  rw [← interior_eq_empty_iff_dense_compl, eq_empty_iff_forall_notMem]
  intro x hx
  have hc : Continuous fun t : unitInterval ↦ Function.update x 2 t := by fun_prop
  have hn : (fun t : unitInterval ↦ Function.update x 2 t) ⁻¹' Z ∈ 𝓝 (x 2) :=
    hc.continuousAt.preimage_mem_nhds (by simpa using mem_interior_iff_mem_nhds.1 hx)
  obtain ⟨a, b, hab, hnh, hsub⟩ := exists_Icc_mem_subset_of_mem_nhds hn
  refine hZ.not_segment x (a := a) (b := b) (lt_of_le_of_ne (hab.1.trans hab.2) ?_) fun t ht ↦
    hsub ht
  rintro rfl
  have hxa : x 2 = a := le_antisymm hab.2 hab.1
  rw [Icc_self, hxa] at hnh
  exact not_isOpen_singleton a (isOpen_singleton_iff_nhds_eq_pure a |>.2
    (le_antisymm (Filter.le_pure_iff.2 hnh) (pure_le_nhds a)))

/-- The covering dimension of the square is at most two. -/
theorem coveringDimLe_square : OpenProblems.CoveringDimLe 2 (Fin 2 → unitInterval) := by
  let f : (Fin 2 → unitInterval) → ℕ → ℝ := fun x i ↦ if h : i < 2 then x ⟨i, h⟩ else √2
  have hf : Continuous f := continuous_pi fun i ↦ by
    by_cases h : i < 2
    · simp only [f, h, dite_true]
      fun_prop
    · simp only [f, h, dite_false]
      exact continuous_const
  have hfi : Function.Injective f := fun x y hxy ↦ funext fun i ↦ Subtype.ext (by
    have := congrFun hxy i
    simp only [f, i.isLt, dite_true] at this
    exact this)
  refine DimensionGap.coveringDimLe_of_largeInductiveDimLe
    (Decomposition.largeInductiveDimLe_of_embedding (hf.isClosedEmbedding hfi).isEmbedding
      fun S q x hS ↦ ?_)
  obtain ⟨i, hi⟩ : ∃ i, 2 ≤ S i := by
    by_contra! h
    have := Fintype.card_le_of_injective (fun i ↦ (⟨S i, h i⟩ : Fin 2)) fun i j hij ↦
      hS (Fin.mk.inj_iff.1 hij)
    simp at this
  refine ⟨i, fun h ↦ irrational_sqrt_two ⟨q i, ?_⟩⟩
  simp only [f, not_lt.2 hi, dite_false] at h
  exact h.symm

/-- The covering dimension of a closed set with nested subcontinua is at most two. -/
theorem Nested.coveringDimLe {X : Set Cube} (hX : Nested X) (hXc : IsClosed X) :
    OpenProblems.CoveringDimLe 2 X := by
  have : CompactSpace X := isCompact_iff_compactSpace.1 hXc.isCompact
  refine DimBasic.coveringDimLe_iff.2 (MonotoneLight.coveringDimLe_of_light
    (⟨fun x i ↦ x.val i.castSucc, continuous_pi fun i ↦
      (continuous_apply _).comp continuous_subtypeVal⟩ : C(X, Fin 2 → unitInterval)) (fun b ↦ ?_)
    (DimBasic.coveringDimLe_iff.1 coveringDimLe_square))
  intro T hT hTp
  have key : ∀ x ∈ T, ∀ y ∈ T, ¬ x.val 2 < y.val 2 := fun x hx y hy hxy ↦ by
    refine hX.not_segment x.val hxy fun t ht ↦ ?_
    obtain ⟨z, hz, hzt⟩ := hTp.intermediate_value hx hy
      (f := fun z ↦ z.val 2)
      ((continuous_apply _).comp continuous_subtypeVal).continuousOn ht
    have : Function.update x.val 2 t = z.val := by
      refine funext fun i ↦ Fin.lastCases ?_ (fun i ↦ ?_) i
      · exact (Function.update_self (2 : Fin 3) t x.val).trans hzt.symm
      · rw [Function.update_of_ne (by fin_cases i <;> decide)]
        exact congrFun ((hT hx).trans (hT hz).symm) i
    rw [this]
    exact z.property
  intro x hx y hy
  refine Subtype.ext (funext fun i ↦ Fin.lastCases ?_ (fun i ↦ ?_) i)
  · exact le_antisymm (not_lt.1 (key y hy x hx)) (not_lt.1 (key x hx y hy))
  · exact congrFun ((hT hx).trans (hT hy).symm) i

/-! ### The complement in the space -/

/-- The inclusion of the cube in the space. -/
def incl (x : Cube) : EuclideanSpace ℝ (Fin 3) := WithLp.toLp 2 fun i ↦ (x i : ℝ)

theorem isClosedEmbedding_incl : IsClosedEmbedding incl :=
  (show Continuous incl by unfold incl; fun_prop).isClosedEmbedding fun x y h ↦
    funext fun i ↦ Subtype.ext (congrArg (fun v : EuclideanSpace ℝ (Fin 3) ↦ v i) h)

theorem mem_range_incl {v : EuclideanSpace ℝ (Fin 3)} :
    v ∈ range incl ↔ ∀ i, v i ∈ Icc (0 : ℝ) 1 :=
  ⟨by rintro ⟨x, rfl⟩ i; exact (x i).property, fun h ↦ ⟨fun i ↦ ⟨v i, h i⟩, rfl⟩⟩

/-- The complement of the cube is connected. -/
theorem isPreconnected_compl_cube : IsPreconnected (range incl)ᶜ := by
  let P : Fin 3 → Set (EuclideanSpace ℝ (Fin 3)) := fun i ↦ {v | v i < 0}
  let Q : Fin 3 → Set (EuclideanSpace ℝ (Fin 3)) := fun i ↦ {v | 1 < v i}
  have hP : ∀ i, IsPreconnected (P i) := fun i ↦
    (convex_halfSpace_lt (EuclideanSpace.proj (𝕜 := ℝ) i).isLinear 0).isPreconnected
  have hQ : ∀ i, IsPreconnected (Q i) := fun i ↦
    (convex_halfSpace_gt (EuclideanSpace.proj (𝕜 := ℝ) i).isLinear 1).isPreconnected
  have h1 : IsPreconnected (⋃ i, P i) := isPreconnected_iUnion
    ⟨WithLp.toLp 2 fun _ ↦ -1, mem_iInter.2 fun i ↦ show (-1 : ℝ) < 0 by norm_num⟩ hP
  have h2 : IsPreconnected (⋃ i, Q i) := isPreconnected_iUnion
    ⟨WithLp.toLp 2 fun _ ↦ 2, mem_iInter.2 fun i ↦ show (1 : ℝ) < 2 by norm_num⟩ hQ
  have h3 := h1.union (WithLp.toLp 2 ![-1, 2, 0])
    (mem_iUnion.2 ⟨0, show (-1 : ℝ) < 0 by norm_num⟩)
    (mem_iUnion.2 ⟨1, show (1 : ℝ) < 2 by norm_num⟩) h2
  convert h3 using 1
  ext v
  rw [mem_compl_iff, mem_range_incl]
  simp only [mem_union, mem_iUnion, P, Q, mem_ofPred_eq, mem_Icc]
  push Not
  constructor
  · rintro ⟨i, hi⟩
    by_cases h : 0 ≤ v i
    exacts [.inr ⟨i, hi h⟩, .inl ⟨i, not_le.1 h⟩]
  · rintro (⟨i, hi⟩ | ⟨i, hi⟩)
    exacts [⟨i, fun h ↦ absurd hi (not_lt.2 h)⟩, ⟨i, fun _ ↦ hi⟩]

/-- A point of the bottom or the top is joined to the complement of the cube. -/
theorem exists_segment {z : Cube} (hz : z 2 = 0 ∨ z 2 = 1) : ∃ S : Set (EuclideanSpace ℝ (Fin 3)),
    IsPreconnected S ∧ incl z ∈ S ∧ (∀ x, incl x ∈ S → x = z) ∧ (S ∩ (range incl)ᶜ).Nonempty := by
  obtain ⟨c, hc⟩ : ∃ c : ℝ, ∀ s : ℝ, 0 < s → (z 2 : ℝ) + s * c ∉ Icc (0 : ℝ) 1 := by
    rcases hz with hz | hz
    · exact ⟨-1, fun s hs h ↦ by rw [hz] at h; simp at h; linarith [h.1]⟩
    · exact ⟨1, fun s hs h ↦ by rw [hz] at h; simp at h; linarith⟩
  let γ : ℝ → EuclideanSpace ℝ (Fin 3) := fun s ↦ incl z + s • EuclideanSpace.single 2 c
  have hγ : Continuous γ := by fun_prop
  have h2 : ∀ s, γ s 2 = z 2 + s * c := fun s ↦ by simp [γ, incl]
  have h0 : γ 0 = incl z := by simp [γ]
  refine ⟨γ '' Icc 0 1, isPreconnected_Icc.image _ hγ.continuousOn, ⟨0, by simp, h0⟩, ?_,
    γ 1, ⟨1, by simp, rfl⟩, fun h ↦ ?_⟩
  · rintro x ⟨s, hs, hsx⟩
    rcases hs.1.eq_or_lt with rfl | hs0
    · exact isClosedEmbedding_incl.injective (hsx.symm.trans h0)
    · refine absurd ?_ (hc s hs0)
      rw [← h2, hsx]
      exact mem_range_incl.1 (mem_range_self x) 2
  · have := mem_range_incl.1 h 2
    rw [h2] at this
    exact hc 1 one_pos this

/-- If the points outside `Z` are joined to the bottom or the top outside `Z`, and `Z` has nested
subcontinua, then the complement of every closed subset of `Z` in the space is connected. -/
theorem isPreconnected_compl {Z : Set Cube} (hZ : Nested Z)
    (h : ∀ x ∉ Z, ∃ K : Set Cube, IsConnected K ∧ x ∈ K ∧
      (K ∩ ({x | x 2 = 0} ∪ {x | x 2 = 1})).Nonempty ∧ Disjoint K Z) {X : Set Cube} (hXZ : X ⊆ Z) :
    IsPreconnected (incl '' X)ᶜ := by
  have hsub : (range incl)ᶜ ⊆ (incl '' Z)ᶜ := compl_subset_compl.2 (image_subset_range _ _)
  have h0 : WithLp.toLp 2 (fun _ ↦ -1) ∈ (range incl)ᶜ := fun h ↦ by
    have := (mem_range_incl.1 h 0).1
    norm_num at this
  have hZc : IsPreconnected (incl '' Z)ᶜ := by
    refine isPreconnected_of_forall (WithLp.toLp 2 fun _ ↦ -1) fun y hy ↦ ?_
    by_cases hyr : y ∈ range incl
    swap
    · exact ⟨_, hsub, h0, hyr, isPreconnected_compl_cube⟩
    obtain ⟨x, rfl⟩ := hyr
    obtain ⟨K, hK, hxK, ⟨z, hzK, hz⟩, hKZ⟩ := h x fun hx ↦ hy (mem_image_of_mem _ hx)
    obtain ⟨S, hS, hzS, hSz, w, hwS, hw⟩ := exists_segment hz
    refine ⟨incl '' K ∪ (S ∪ (range incl)ᶜ), ?_, .inr (.inr h0), .inl (mem_image_of_mem _ hxK),
      (hK.isPreconnected.image _ isClosedEmbedding_incl.continuous.continuousOn).union (incl z)
        (mem_image_of_mem _ hzK) (.inl hzS) (hS.union w hwS hw isPreconnected_compl_cube)⟩
    refine union_subset ?_ (union_subset ?_ hsub)
    · rintro _ ⟨k, hk, rfl⟩ ⟨k', hk', hkk⟩
      exact disjoint_left.1 hKZ hk (isClosedEmbedding_incl.injective hkk ▸ hk')
    · rintro _ hsS ⟨k, hk, rfl⟩
      exact disjoint_left.1 hKZ hzK (hSz k hsS ▸ hk)
  refine hZc.subset_closure (compl_subset_compl.2 (image_mono hXZ)) fun y _ ↦ ?_
  by_cases hyr : y ∈ range incl
  · obtain ⟨x, rfl⟩ := hyr
    refine closure_mono ?_ (image_closure_subset_closure_image isClosedEmbedding_incl.continuous
      (mem_image_of_mem _ (hZ.dense_compl x)))
    rintro _ ⟨k, hk, rfl⟩ ⟨k', hk', hkk⟩
    exact hk (isClosedEmbedding_incl.injective hkk ▸ hk')
  · exact subset_closure (hsub hyr)

end TopologyByExample.OpenProblems.Resolved.DrilledSeparators
