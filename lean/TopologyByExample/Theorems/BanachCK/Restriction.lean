/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Miljutin

/-!
# Splitting continuous functions along a closed subset

For functions with values in any real normed space, the kernel of restriction
to a closed subset `A` of a compact Hausdorff space `K` is linearly isometric
to the functions vanishing at infinity on its complement.
A bounded linear extension operator splits off the remaining factor `C(A, ℝ)`.
For compact metrizable spaces such an operator always exists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable {K : Type*} [TopologicalSpace K] {A : Set K}

section

variable {E : Type*} [NormedAddCommGroup E]

/-- Extension by zero from an open subspace of a Hausdorff space. -/
def extendZero [T2Space K] {U : Set K} (hU : IsOpen U) (g : C₀(U, E)) : C(K, E) := by
  classical
  let f (x : K) := if hx : x ∈ U then g ⟨x, hx⟩ else 0
  refine ⟨f, continuous_iff_continuousAt.mpr fun x ↦ ?_⟩
  by_cases hx : x ∈ U
  · have h : ContinuousOn f U := by
      apply continuousOn_iff_continuous_domRestrict.mpr
      exact (map_continuous g).congr fun y ↦ (show f y = g y from dite_eq_left y.property).symm
    exact h.continuousAt (hU.mem_nhds hx)
  · have hx0 : f x = 0 := dite_eq_right hx
    rw [ContinuousAt, hx0]
    intro V hV
    obtain ⟨F, hF, hFV⟩ := mem_cocompact.mp ((zero_at_infty g) hV)
    have ho := (hF.image continuous_subtypeVal).isClosed.isOpen_compl
    have hxF : x ∉ Subtype.val '' F := by
      rintro ⟨y, _, rfl⟩
      exact hx y.property
    apply mem_of_superset (ho.mem_nhds hxF)
    intro y hy
    change f y ∈ V
    by_cases hyU : y ∈ U
    · rw [show f y = g ⟨y, hyU⟩ from dite_eq_left hyU]
      exact hFV (show (⟨y, hyU⟩ : U) ∉ F from fun h ↦ hy ⟨_, h, rfl⟩)
    · rw [show f y = 0 from dite_eq_right hyU]
      exact mem_of_mem_nhds hV

/-- Extension preserves each value on the original domain. -/
@[simp]
theorem extendZero_apply [T2Space K] {U : Set K} (hU : IsOpen U) (g : C₀(U, E)) (x : U) :
    extendZero hU g x = g x := dite_eq_left x.property

/-- Outside the domain the extension vanishes. -/
theorem extendZero_apply_of_notMem [T2Space K] {U : Set K} (hU : IsOpen U) (g : C₀(U, E))
    {x : K} (hx : x ∉ U) : extendZero hU g x = 0 := dite_eq_right hx

variable [CompactSpace K] (E) [NormedSpace ℝ E]

/-- On a compact space every continuous function vanishes at infinity.
The identification preserves the supremum norm. -/
def vectorCompactEquivZeroAtInfty : C(K, E) ≃ₗᵢ[ℝ] C₀(K, E) where
  toEquiv := ZeroAtInftyContinuousMap.ContinuousMap.liftZeroAtInfty
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  norm_map' f := by
    let g : C₀(K, E) := ZeroAtInftyContinuousMap.ContinuousMap.liftZeroAtInfty f
    exact le_antisymm ((C0.norm_le (norm_nonneg _)).mpr fun x ↦ f.norm_coe_le_norm x)
      ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ C0.norm_apply_le g x)

/-- The identification on compact spaces is pointwise the identity. -/
@[simp]
theorem vectorCompactEquivZeroAtInfty_apply (f : C(K, E)) (x : K) :
    vectorCompactEquivZeroAtInfty E f x = f x := rfl

/-- Bounded linear restriction to a compact subspace. -/
def vectorRestrictCLM (A : Set K) [CompactSpace A] : C(K, E) →L[ℝ] C(A, E) :=
  ContinuousMap.compCLM ℝ E ⟨Subtype.val, continuous_subtypeVal⟩

omit [CompactSpace K] in
/-- Evaluation of restriction. -/
@[simp]
theorem vectorRestrictCLM_apply [CompactSpace A] (f : C(K, E)) (x : A) :
    vectorRestrictCLM E A f x = f x := rfl

variable {E}

/-- Restricting a continuous function which vanishes on `A` to the complement
gives a function vanishing at infinity. -/
def restrictCompl (f : C(K, E)) (hf : ∀ x ∈ A, f x = 0) : C₀(↥(Aᶜ), E) where
  toFun x := f x
  continuous_toFun := f.continuous.comp continuous_subtypeVal
  zero_at_infty' := by
    intro V hV
    obtain ⟨W, hWV, hWo, hW⟩ := mem_nhds_iff.mp hV
    have hs : (f ⁻¹' W)ᶜ ⊆ range (Subtype.val : ↥(Aᶜ) → K) := by
      rw [Subtype.range_coe]
      intro x hx hxA
      exact hx (show f x ∈ W by rw [hf x hxA]; exact hW)
    refine mem_cocompact.mpr ⟨_, IsInducing.subtypeVal.isCompact_preimage'
      (hWo.preimage f.continuous).isClosed_compl.isCompact hs, ?_⟩
    exact fun _ hx ↦ hWV (not_not.mp hx)

variable (E)

/-- The restriction kernel with its supremum norm. -/
abbrev vectorRestrictionKernel (A : Set K) [CompactSpace A] : Submodule ℝ C(K, E) :=
  LinearMap.ker (vectorRestrictCLM E A).toLinearMap

variable {E}

omit [CompactSpace K] in
/-- Membership in the restriction kernel means vanishing on the closed set. -/
theorem mem_vectorRestrictionKernel_iff [CompactSpace A] {f : C(K, E)} :
    f ∈ vectorRestrictionKernel E A ↔ ∀ x ∈ A, f x = 0 := by
  change vectorRestrictCLM E A f = 0 ↔ _
  exact ⟨fun h x hx ↦ DFunLike.congr_fun h ⟨x, hx⟩,
    fun h ↦ ContinuousMap.ext fun x ↦ h x x.property⟩

variable (E)

/-- Restriction to the complement of `A` identifies the functions vanishing on
`A` isometrically with the functions on `Aᶜ` vanishing at infinity. -/
def vectorRestrictionKernelEquiv [T2Space K] [CompactSpace A] (hA : IsClosed A) :
    vectorRestrictionKernel E A ≃ₗᵢ[ℝ] C₀(↥(Aᶜ), E) where
  toFun f := restrictCompl f.val (mem_vectorRestrictionKernel_iff.mp f.property)
  invFun g := ⟨extendZero hA.isOpen_compl g, mem_vectorRestrictionKernel_iff.mpr
    fun _ hx ↦ extendZero_apply_of_notMem hA.isOpen_compl g (not_not.mpr hx)⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv f := by
    apply Subtype.ext
    apply ContinuousMap.ext
    intro x
    have hf := mem_vectorRestrictionKernel_iff.mp f.property
    change extendZero hA.isOpen_compl (restrictCompl f.val hf) x = f.val x
    by_cases hx : x ∈ A
    · rw [extendZero_apply_of_notMem _ _ (not_not.mpr hx), hf x hx]
    · exact extendZero_apply hA.isOpen_compl (restrictCompl f.val hf) (⟨x, hx⟩ : ↥(Aᶜ))
  right_inv g := ZeroAtInftyContinuousMap.ext (extendZero_apply hA.isOpen_compl g)
  norm_map' f := by
    have hf := mem_vectorRestrictionKernel_iff.mp f.property
    change ‖restrictCompl f.val hf‖ = ‖f.val‖
    refine le_antisymm ((C0.norm_le (norm_nonneg _)).mpr fun x ↦
      f.val.norm_coe_le_norm x) ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ ?_)
    by_cases hx : x ∈ A
    · rw [hf x hx, norm_zero]
      exact norm_nonneg _
    · exact C0.norm_apply_le (restrictCompl f.val hf) ⟨x, hx⟩

end

variable [CompactSpace K]

/-- Scalar continuous functions on a compact space vanish at infinity. -/
def compactEquivZeroAtInfty : C(K, ℝ) ≃ₗᵢ[ℝ] C₀(K, ℝ) := vectorCompactEquivZeroAtInfty ℝ

/-- The scalar compact identification preserves each value. -/
@[simp]
theorem compactEquivZeroAtInfty_apply (f : C(K, ℝ)) (x : K) :
    compactEquivZeroAtInfty f x = f x := rfl

/-- Bounded linear restriction of scalar functions. -/
def restrictCLM (A : Set K) [CompactSpace A] : C(K, ℝ) →L[ℝ] C(A, ℝ) :=
  vectorRestrictCLM ℝ A

omit [CompactSpace K] in
/-- Evaluation of scalar restriction. -/
@[simp]
theorem restrictCLM_apply [CompactSpace A] (f : C(K, ℝ)) (x : A) :
    restrictCLM A f x = f x := rfl

/-- The scalar restriction kernel. -/
abbrev restrictionKernel (A : Set K) [CompactSpace A] : Submodule ℝ C(K, ℝ) :=
  LinearMap.ker (restrictCLM A).toLinearMap

omit [CompactSpace K] in
/-- Membership in the scalar restriction kernel means vanishing on the closed set. -/
theorem mem_restrictionKernel_iff [CompactSpace A] {f : C(K, ℝ)} :
    f ∈ restrictionKernel A ↔ ∀ x ∈ A, f x = 0 := mem_vectorRestrictionKernel_iff

/-- The scalar restriction kernel consists of functions vanishing at infinity
on the complement. -/
def restrictionKernelEquiv [T2Space K] [CompactSpace A] (hA : IsClosed A) :
    restrictionKernel A ≃ₗᵢ[ℝ] C₀(↥(Aᶜ), ℝ) := vectorRestrictionKernelEquiv ℝ hA

section

variable [T2Space K] [CompactSpace A] (hA : IsClosed A)
  (E : C(A, ℝ) →L[ℝ] C(K, ℝ)) (hE : ∀ (f : C(A, ℝ)) (x : A), E f x = f x)

/-- A bounded linear extension operator on `A` gives a product decomposition of `C(K)`. -/
def splitRestriction :
    C(K, ℝ) ≃L[ℝ] C(A, ℝ) × C₀(↥(Aᶜ), ℝ) :=
  let c := ComplementedEmbedding.ofExtension
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(A, K)) E fun f ↦ ContinuousMap.ext (hE f)
  c.splitEquiv.trans ((ContinuousLinearEquiv.refl ℝ C(A, ℝ)).prodCongr
    (restrictionKernelEquiv hA).toContinuousLinearEquiv)

/-- The first component is restriction. -/
@[simp]
theorem splitRestriction_fst (f : C(K, ℝ)) :
    (splitRestriction hA E hE f).1 = restrictCLM A f := rfl

/-- The second component records the difference with the chosen extension. -/
@[simp]
theorem splitRestriction_snd (f : C(K, ℝ)) (x : ↥(Aᶜ)) :
    (splitRestriction hA E hE f).2 x = f x - E (restrictCLM A f) x := rfl

/-- Reconstruction adds the zero extension to the chosen extension from `A`. -/
theorem splitRestriction_symm_apply (f : C(A, ℝ)) (g : C₀(↥(Aᶜ), ℝ)) :
    (splitRestriction hA E hE).symm (f, g) = E f + extendZero hA.isOpen_compl g := rfl

end

/-- Splitting along an arbitrary closed subset of a compact metrizable space. -/
theorem nonempty_splitRestriction [MetrizableSpace K] [CompactSpace A] (hA : IsClosed A) :
    Nonempty (C(K, ℝ) ≃L[ℝ] C(A, ℝ) × C₀(↥(Aᶜ), ℝ)) := by
  let := metrizableSpaceMetric K
  rcases A.eq_empty_or_nonempty with h | h
  · exact ⟨splitRestriction hA 0 fun _ x ↦ (h ▸ x.property : x.val ∈ (∅ : Set K)).elim⟩
  obtain ⟨E, -, hE⟩ := exists_extensionOperator hA h
  exact ⟨splitRestriction hA E hE⟩

end TopologyByExample.BanachCK
