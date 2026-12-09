/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.L2ConvolutionBasic
public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.MeasureTheory.Function.L2Space
public import Mathlib.MeasureTheory.Function.LpSpace.ContinuousFunctions
public import Mathlib.MeasureTheory.Group.Measure
public import Mathlib.Topology.UrysohnsLemma

/-!
# Translations and convolution operators on `L²` of a compact abelian group

Let `G` be a compact abelian topological group with a finite left-invariant Borel measure `μ`.
On `E = L²(μ)` (complex valued) we define

* the translation operators `translOp μ a`, with `(translOp μ a f) x = f (a * x)`: linear
  isometries with `translOp μ a ∘ translOp μ a⁻¹ = id`, pairwise commuting;
* for a continuous kernel `k`, the family `kernelVec μ k x = (y ↦ conj (k (x * y⁻¹)))` of
  vectors of `E`, which depends continuously on `x` and satisfies
  `⟪kernelVec μ k (a * x), f⟫ = ⟪kernelVec μ k x, translOp μ a f⟫`;
* the convolution operator `convOp μ k`, sending `f` to the class of the continuous function
  `x ↦ ⟪kernelVec μ k x, f⟫ = ∫ k (x * y⁻¹) f y dμ(y)`. It is compact (via
  `isCompactOperator_evalCLM`) and commutes with all translations;
* the operator `convSq μ k = (convOp μ k)† ∘ convOp μ k`, which is moreover self-adjoint.

Using `convSq` instead of a convolution operator with a symmetric kernel avoids any use of
Fubini's theorem: self-adjointness is automatic. Finally, for `g ≠ 1` and a continuous bump `k`
concentrated near `1` (so that `k z` and `k (g * z)` never both differ from zero), the
translation by `g` moves a vector in the range of `convSq μ k` (`exists_mem_range_convSq_ne`),
provided `μ` charges nonempty open sets.

These are the analytic ingredients of the standard textbook proof of the abelian case of the
Peter–Weyl theorem (Peter and Weyl, 1927); the arrangement here (the operator `T† T`, and
compactness through `evalCLM`) is our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open MeasureTheory Set Filter Topology ComplexConjugate Pointwise

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

section Topology

variable {G : Type*} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Left multiplication by `a`, as a continuous map. -/
def leftMul (a : G) : C(G, G) := ⟨(a * ·), continuous_const.mul continuous_id⟩

@[simp]
theorem leftMul_apply (a x : G) : leftMul a x = a * x := rfl

/-- The continuous family of functions `x ↦ (y ↦ conj (k (x * y⁻¹)))`. -/
noncomputable def kernelFamily (k : C(G, ℂ)) : C(G, C(G, ℂ)) :=
  ContinuousMap.curry ⟨fun p : G × G => conj (k (p.1 * p.2⁻¹)),
    Complex.continuous_conj.comp (k.continuous.comp (continuous_fst.mul continuous_snd.inv))⟩

@[simp]
theorem kernelFamily_apply (k : C(G, ℂ)) (x y : G) :
    kernelFamily k x y = conj (k (x * y⁻¹)) := rfl

/-- For `g ≠ 1` there is a continuous `k` with `k 1 ≠ 0` such that `k z` and `k (g * z)` are
never both nonzero. -/
theorem exists_bump [CompactSpace G] [T2Space G] {g : G} (hg : g ≠ 1) :
    ∃ k : C(G, ℂ), k 1 ≠ 0 ∧ ∀ z, k z = 0 ∨ k (g * z) = 0 := by
  have hW : ({g}ᶜ : Set G) ∈ 𝓝 (1 : G) :=
    isOpen_compl_singleton.mem_nhds (Ne.symm hg)
  obtain ⟨U, hU, hUW⟩ := exists_nhds_one_split hW
  set V := U ∩ U⁻¹
  have hV : V ∈ 𝓝 (1 : G) := inter_mem hU (inv_mem_nhds_one G hU)
  have hVg : ∀ z, z ∈ V → g * z ∈ V → False := by
    intro z hz hgz
    have := hUW (g * z) hgz.1 z⁻¹ hz.2
    simp at this
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed
    (isOpen_interior.isClosed_compl) (isClosed_singleton (x := (1 : G)))
    (Set.disjoint_singleton_right.mpr (by simpa using mem_interior_iff_mem_nhds.mpr hV))
  refine ⟨⟨fun z => (f z : ℂ), Complex.continuous_ofReal.comp f.continuous⟩, ?_, ?_⟩
  · simp [hf1 (mem_singleton (1 : G))]
  · intro z
    by_contra! h
    have hz : ∀ w, (f w : ℂ) ≠ 0 → w ∈ V := by
      intro w hw
      by_contra hwV
      exact hw (by simp [hf0 (fun h' => hwV (interior_subset h'))])
    exact hVg z (hz z h.1) (hz (g * z) h.2)

end Topology

variable {G : Type*} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]
  [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [μ.IsMulLeftInvariant]

/-- Translation `f ↦ f (a * ·)` on `L²(μ)`, as a linear isometry. -/
noncomputable def translLI (a : G) : Lp ℂ 2 μ →ₗᵢ[ℂ] Lp ℂ 2 μ :=
  Lp.compMeasurePreservingₗᵢ ℂ (a * ·) (measurePreserving_mul_left μ a)

/-- Translation `f ↦ f (a * ·)` on `L²(μ)`, as a continuous linear map. -/
noncomputable def translOp (a : G) : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ :=
  (translLI μ a).toContinuousLinearMap

theorem translOp_eq (a : G) (f : Lp ℂ 2 μ) : translOp μ a f = translLI μ a f := rfl

theorem coeFn_translOp (a : G) (f : Lp ℂ 2 μ) : translOp μ a f =ᵐ[μ] f ∘ (a * ·) :=
  Lp.coeFn_compMeasurePreserving f _

theorem norm_translOp (a : G) (f : Lp ℂ 2 μ) : ‖translOp μ a f‖ = ‖f‖ :=
  (translLI μ a).norm_map f

theorem inner_translOp (a : G) (f g : Lp ℂ 2 μ) :
    inner ℂ (translOp μ a f) (translOp μ a g) = inner ℂ f g :=
  (translLI μ a).inner_map_map f g

theorem translOp_translOp (a b : G) (f : Lp ℂ 2 μ) :
    translOp μ a (translOp μ b f) = translOp μ (b * a) f := by
  apply Lp.ext
  have h1 := coeFn_translOp μ a (translOp μ b f)
  have h2 := (measurePreserving_mul_left μ a).quasiMeasurePreserving.ae_eq_comp
    (coeFn_translOp μ b f)
  have h3 := coeFn_translOp μ (b * a) f
  filter_upwards [h1, h2, h3] with x hx1 hx2 hx3
  rw [hx1, hx2, hx3]
  simp [mul_assoc]

theorem translOp_one (f : Lp ℂ 2 μ) : translOp μ 1 f = f := by
  apply Lp.ext
  filter_upwards [coeFn_translOp μ 1 f] with x hx
  rw [hx]
  simp

theorem translOp_translOp_inv (a : G) (f : Lp ℂ 2 μ) :
    translOp μ a (translOp μ a⁻¹ f) = f := by
  rw [translOp_translOp, inv_mul_cancel, translOp_one]

theorem translOp_comm (a b : G) :
    (translOp μ a).comp (translOp μ b) = (translOp μ b).comp (translOp μ a) := by
  ext1 f
  simp only [ContinuousLinearMap.comp_apply, translOp_translOp, mul_comm]

theorem adjoint_translOp (a : G) :
    ContinuousLinearMap.adjoint (translOp μ a) = translOp μ a⁻¹ := by
  symm
  rw [ContinuousLinearMap.eq_adjoint_iff]
  intro f g
  rw [← inner_translOp μ a, translOp_translOp_inv]

variable [CompactSpace G] [IsFiniteMeasure μ]

theorem translOp_toLp (a : G) (F : C(G, ℂ)) :
    translOp μ a (ContinuousMap.toLp 2 μ ℂ F) =
      ContinuousMap.toLp 2 μ ℂ (F.comp (leftMul a)) := by
  apply Lp.ext
  have h1 := coeFn_translOp μ a (ContinuousMap.toLp 2 μ ℂ F)
  have h2 := (measurePreserving_mul_left μ a).quasiMeasurePreserving.ae_eq_comp
    (ContinuousMap.coeFn_toLp (p := 2) (𝕜 := ℂ) μ F)
  have h3 := ContinuousMap.coeFn_toLp (p := 2) (𝕜 := ℂ) μ (F.comp (leftMul a))
  filter_upwards [h1, h2, h3] with x hx1 hx2 hx3
  rw [hx1, hx2, hx3]
  rfl


/-- The continuous family of vectors `x ↦ (y ↦ conj (k (x * y⁻¹)))` of `L²(μ)`. -/
noncomputable def kernelVec (k : C(G, ℂ)) : C(G, Lp ℂ 2 μ) :=
  ⟨fun x => ContinuousMap.toLp 2 μ ℂ (kernelFamily k x),
    (ContinuousMap.toLp 2 μ ℂ).continuous.comp (kernelFamily k).continuous⟩

omit [μ.IsMulLeftInvariant] in
theorem kernelVec_apply (k : C(G, ℂ)) (x : G) :
    kernelVec μ k x = ContinuousMap.toLp 2 μ ℂ (kernelFamily k x) := rfl

theorem kernelVec_mul (k : C(G, ℂ)) (a x : G) :
    kernelVec μ k (a * x) = translOp μ a⁻¹ (kernelVec μ k x) := by
  rw [kernelVec_apply, kernelVec_apply, translOp_toLp]
  congr 1
  ext y
  simp only [kernelFamily_apply, ContinuousMap.comp_apply, leftMul_apply]
  congr 2
  rw [mul_inv_rev, inv_inv, mul_comm y⁻¹ a, ← mul_assoc, mul_comm x a]

theorem inner_kernelVec_mul (k : C(G, ℂ)) (a x : G) (f : Lp ℂ 2 μ) :
    inner ℂ (kernelVec μ k (a * x)) f = inner ℂ (kernelVec μ k x) (translOp μ a f) := by
  rw [kernelVec_mul, ← inner_translOp μ a, translOp_translOp_inv]

/-- The convolution operator with kernel `k` on `L²(μ)`:
`f ↦ (x ↦ ∫ k (x * y⁻¹) f y dμ(y))`, factored through continuous functions. -/
noncomputable def convOp (k : C(G, ℂ)) : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ :=
  (ContinuousMap.toLp 2 μ ℂ).comp (evalCLM (kernelVec μ k))

omit [μ.IsMulLeftInvariant] in
theorem convOp_apply (k : C(G, ℂ)) (f : Lp ℂ 2 μ) :
    convOp μ k f = ContinuousMap.toLp 2 μ ℂ (evalCLM (kernelVec μ k) f) := rfl

omit [μ.IsMulLeftInvariant] in
theorem isCompactOperator_convOp (k : C(G, ℂ)) : IsCompactOperator (convOp μ k) :=
  (isCompactOperator_evalCLM (kernelVec μ k)).clm_comp (ContinuousMap.toLp 2 μ ℂ)

theorem evalCLM_translOp (k : C(G, ℂ)) (a : G) (f : Lp ℂ 2 μ) :
    evalCLM (kernelVec μ k) (translOp μ a f) = (evalCLM (kernelVec μ k) f).comp (leftMul a) := by
  ext x
  simp [inner_kernelVec_mul]

theorem convOp_translOp (k : C(G, ℂ)) (a : G) (f : Lp ℂ 2 μ) :
    convOp μ k (translOp μ a f) = translOp μ a (convOp μ k f) := by
  rw [convOp_apply, convOp_apply, evalCLM_translOp, translOp_toLp]

/-- The compact self-adjoint operator `T† T` for the convolution operator `T = convOp μ k`. -/
noncomputable def convSq (k : C(G, ℂ)) : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ :=
  (ContinuousLinearMap.adjoint (convOp μ k)).comp (convOp μ k)

omit [μ.IsMulLeftInvariant] in
theorem isCompactOperator_convSq (k : C(G, ℂ)) : IsCompactOperator (convSq μ k) :=
  (isCompactOperator_convOp μ k).clm_comp _

omit [μ.IsMulLeftInvariant] in
theorem isSymmetric_convSq (k : C(G, ℂ)) : (convSq μ k : Lp ℂ 2 μ →ₗ[ℂ] Lp ℂ 2 μ).IsSymmetric := by
  have h := (IsSelfAdjoint.star_mul_self (convOp μ k)).isSymmetric
  rwa [ContinuousLinearMap.star_eq_adjoint] at h

theorem adjoint_convOp_translOp (k : C(G, ℂ)) (a : G) (f : Lp ℂ 2 μ) :
    ContinuousLinearMap.adjoint (convOp μ k) (translOp μ a f) =
      translOp μ a (ContinuousLinearMap.adjoint (convOp μ k) f) := by
  set T := convOp μ k
  refine ext_inner_right ℂ fun w => ?_
  calc inner ℂ (T.adjoint (translOp μ a f)) w
      = inner ℂ (translOp μ a f) (T w) := T.adjoint_inner_left _ _
    _ = inner ℂ (translOp μ a f) (translOp μ a (translOp μ a⁻¹ (T w))) := by
        rw [translOp_translOp_inv]
    _ = inner ℂ f (T (translOp μ a⁻¹ w)) := by
        rw [inner_translOp, convOp_translOp]
    _ = inner ℂ (T.adjoint f) (translOp μ a⁻¹ w) := (T.adjoint_inner_left _ _).symm
    _ = inner ℂ (translOp μ a (T.adjoint f)) w := by
        rw [← inner_translOp μ a, translOp_translOp_inv]

theorem convSq_translOp (k : C(G, ℂ)) (a : G) (f : Lp ℂ 2 μ) :
    convSq μ k (translOp μ a f) = translOp μ a (convSq μ k f) := by
  simp only [convSq, ContinuousLinearMap.comp_apply, convOp_translOp, adjoint_convOp_translOp]

theorem convSq_comp_translOp (k : C(G, ℂ)) (a : G) :
    (convSq μ k).comp (translOp μ a) = (translOp μ a).comp (convSq μ k) := by
  ext1 f
  exact convSq_translOp μ k a f

variable [μ.IsOpenPosMeasure]

omit [μ.IsMulLeftInvariant] in
theorem kernelVec_one_ne_zero {k : C(G, ℂ)} (hk : k 1 ≠ 0) : kernelVec μ k 1 ≠ 0 := by
  intro h
  rw [kernelVec_apply, ← map_zero (ContinuousMap.toLp 2 μ ℂ),
    ContinuousMap.toLp_inj] at h
  have := congrArg (fun F : C(G, ℂ) => F 1) h
  simp [hk] at this

theorem translOp_convOp_ne {g : G} {k : C(G, ℂ)} (hk : k 1 ≠ 0)
    (hkg : ∀ z, k z = 0 ∨ k (g * z) = 0) :
    translOp μ g (convOp μ k (kernelVec μ k 1)) ≠ convOp μ k (kernelVec μ k 1) := by
  intro h
  rw [convOp_apply, translOp_toLp, ContinuousMap.toLp_inj] at h
  have h1 := congrArg (fun F : C(G, ℂ) => F 1) h
  simp only [ContinuousMap.comp_apply, leftMul_apply, mul_one, evalCLM_apply] at h1
  have hg0 : inner ℂ (kernelVec μ k g) (kernelVec μ k 1) = 0 := by
    rw [kernelVec_apply, kernelVec_apply, ContinuousMap.inner_toLp]
    refine (integral_congr_ae (Eventually.of_forall fun y => ?_)).trans (integral_zero G ℂ)
    simp only [kernelFamily_apply, one_mul, Complex.conj_conj]
    rcases hkg y⁻¹ with h0 | h0
    · simp [h0]
    · simp [h0]
  rw [hg0] at h1
  exact inner_self_ne_zero.mpr (kernelVec_one_ne_zero μ hk) h1.symm

/-- Translation by `g` moves a vector of the range of `convSq μ k`, for a bump `k` as in
`exists_bump`. -/
theorem exists_mem_range_convSq_ne {g : G} {k : C(G, ℂ)} (hk : k 1 ≠ 0)
    (hkg : ∀ z, k z = 0 ∨ k (g * z) = 0) :
    ∃ y ∈ LinearMap.range (convSq μ k : Lp ℂ 2 μ →ₗ[ℂ] Lp ℂ 2 μ), translOp μ g y ≠ y := by
  set f := kernelVec μ k 1
  refine ⟨convSq μ k f, ⟨f, rfl⟩, fun h => translOp_convOp_ne μ hk hkg ?_⟩
  have hker : translOp μ g f - f ∈ (convSq μ k : Lp ℂ 2 μ →ₗ[ℂ] Lp ℂ 2 μ).ker := by
    rw [LinearMap.mem_ker, ContinuousLinearMap.coe_coe, map_sub, convSq_translOp, h, sub_self]
  rw [convSq, ContinuousLinearMap.ker_adjoint_comp_self, LinearMap.mem_ker,
    ContinuousLinearMap.coe_coe, map_sub, convOp_translOp, sub_eq_zero] at hker
  exact hker

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
