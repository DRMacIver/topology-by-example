/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Regular
import TopologyByExample.OpenProblems.Solutions.CompactAbelian.L2ConvolutionBasic
import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.MeasureTheory.Function.LpSpace.ContinuousFunctions
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.NoncommRing

/-!
# Compact groups admit normal kernels detecting each nonidentity element

For the left regular representation let `w` be a nonzero displacement by the
element to detect. Matrix coefficients against the orbit of `w` give a compact
intertwiner `A` into Haar L². We use the compact evaluation operator from
Lucas Wiman's abelian Peter–Weyl proof and its spectral approach. Here the
vector `A w` is nonzero by evaluation at one, so a nonzero eigenspace of
`A* A` detects the element. No commutativity of the group is needed.

In this finite-dimensional representation the operator norm is continuous
in the group parameter. A subgroup mapped close enough to the identity
lies in the kernel by the growth estimate for squaring.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Set Filter Topology MeasureTheory
open Module Module.End
open scoped ComplexInnerProductSpace
open TopologyByExample.OpenProblems.Solutions.CompactAbelian

section Operator

variable {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [CompactSpace H] [T2Space H] [MeasurableSpace H] [BorelSpace H]
    (μ : Measure H) [μ.IsHaarMeasure]

private theorem moved_regular (x : H) (hx : x ≠ 1) :
    ∃ v, translation μ x v ≠ v := by
  obtain ⟨g, h1, hx', _⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hx)
  let f : C(H, ℂ) := ⟨fun a ↦ g a, Complex.continuous_ofReal.comp g.continuous⟩
  let v := ContinuousMap.toLp 2 μ ℂ f
  have he : ⇑v =ᵐ[μ] f := ContinuousMap.coeFn_toLp μ f
  refine ⟨v, fun h ↦ ?_⟩
  have hw := translation_ae μ x he
  rw [h] at hw
  have hf := Measure.eq_of_ae_eq (he.symm.trans hw) f.continuous
    (f.continuous.comp (continuous_const_mul _))
  have h0 : g x = 0 := h1 (mem_singleton _)
  have hu : g 1 = 1 := hx' (mem_singleton _)
  simpa [f, h0, hu] using congrFun hf x

variable [μ.InnerRegularCompactLTTop]

private def orbitVector (w : Lp ℂ 2 μ) : C(H, Lp ℂ 2 μ) :=
  ⟨fun y ↦ translation μ y w, continuous_translation μ w⟩

private def orbitOperator (w : Lp ℂ 2 μ) : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ :=
  (ContinuousMap.toLp 2 μ ℂ).comp (evalCLM (orbitVector μ w))

private theorem orbit_nonzero (w : Lp ℂ 2 μ) (hw : w ≠ 0) :
    orbitOperator μ w w ≠ 0 := by
  intro h
  have hz : evalCLM (orbitVector μ w) w = 0 :=
    ContinuousMap.toLp_injective (p := 2) (𝕜 := ℂ) μ (h.trans (map_zero _).symm)
  have he := DFunLike.congr_fun hz 1
  change ⟪translation μ 1 w, w⟫ = 0 at he
  rw [map_one, one_apply_eq_self] at he
  exact hw (inner_self_eq_zero.mp he)

private theorem orbit_commute (w : Lp ℂ 2 μ) (a : H) :
    orbitOperator μ w * translation μ a = translation μ a * orbitOperator μ w := by
  ext v : 1
  apply Lp.ext
  have hv : ⇑(orbitOperator μ w v) =ᵐ[μ] ⇑(evalCLM (orbitVector μ w) v) :=
    ContinuousMap.coeFn_toLp μ _
  have ht := translation_ae μ a hv
  refine (ContinuousMap.coeFn_toLp (p := 2) (𝕜 := ℂ) μ
    (evalCLM (orbitVector μ w) (translation μ a v))).trans ?_
  refine EventuallyEq.trans (EventuallyEq.of_eq ?_) ht.symm
  funext b
  change ⟪translation μ b w, translation μ a v⟫ = ⟪translation μ (a⁻¹ * b) w, v⟫
  rw [map_mul, mul_apply_eq_comp, translation_inner μ a⁻¹, inv_inv]

private theorem compact_commutant (w : Lp ℂ 2 μ) (hw : w ≠ 0) :
    ∃ T : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ, IsCompactOperator T ∧ IsSelfAdjoint T ∧
      T w ≠ 0 ∧ ∀ a, T * translation μ a = translation μ a * T := by
  let A := orbitOperator μ w
  have hc : IsCompactOperator A :=
    (isCompactOperator_evalCLM (orbitVector μ w)).clm_comp (ContinuousMap.toLp 2 μ ℂ)
  refine ⟨star A * A, hc.clm_comp (star A), ?_, ?_, ?_⟩
  · change star (star A * A) = star A * A
    rw [star_mul, star_star]
  · intro h
    apply orbit_nonzero μ w hw
    apply inner_self_eq_zero (𝕜 := ℂ) |>.mp
    change ⟪A w, A w⟫ = 0
    rw [← ContinuousLinearMap.adjoint_inner_right, ← ContinuousLinearMap.star_eq_adjoint,
      ← mul_apply_eq_comp, h, inner_zero_right]
  · intro a
    have ht : A * translation μ a⁻¹ = translation μ a⁻¹ * A := orbit_commute μ w _
    have he := congrArg star ht.symm
    rw [star_mul, star_mul, translation_star, inv_inv] at he
    rw [mul_assoc, show A * translation μ a = _ from orbit_commute μ w a,
      ← mul_assoc, he, mul_assoc]

end Operator

section Spectrum

variable {H E : Type} [Group H]
    [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

private theorem moved_space (π : H →* (E →L[ℂ] E)) (hu : ∀ a, star (π a) = π a⁻¹)
    (T : E →L[ℂ] E) (hc : IsCompactOperator T) (hs : IsSelfAdjoint T)
    (ht : ∀ a, T * π a = π a * T)
    (x : H) (v : E) (hv : T (π x v - v) ≠ 0) :
    ∃ V : Submodule ℂ E, FiniteDimensional ℂ V ∧ (∀ a, ∀ u ∈ V, π a u ∈ V) ∧
      ∃ u ∈ V, π x u ≠ u := by
  let w := π x v - v
  have moved : ∃ c : ℂ, c ≠ 0 ∧ ∃ u ∈ eigenspace (T : E →ₗ[ℂ] E) c, π x u ≠ u := by
    by_contra! he
    apply hv
    rw [← Submodule.mem_bot (R := ℂ),
      ← ContinuousLinearMap.orthogonalComplement_iSup_eigenspaces_eq_bot hc hs.isSymmetric,
      ← Submodule.iInf_orthogonal, Submodule.mem_iInf]
    intro c
    rw [Submodule.mem_orthogonal]
    intro u hu'
    have htu : T u = c • u := mem_eigenspace_iff.mp hu'
    change ⟪u, T w⟫ = 0
    rw [← ContinuousLinearMap.adjoint_inner_left, ← ContinuousLinearMap.star_eq_adjoint,
      show star T = T from hs, htu, inner_smul_left]
    rcases eq_or_ne c 0 with rfl | h
    · simp
    have hinv : π x⁻¹ u = u := by
      calc
        π x⁻¹ u = π x⁻¹ (π x u) := by rw [he c h u hu']
        _ = u := by rw [← mul_apply_eq_comp, ← map_mul, inv_mul_cancel, map_one, one_apply_eq_self]
    rw [show w = π x v - v from rfl, inner_sub_right, ← ContinuousLinearMap.adjoint_inner_left,
      ← ContinuousLinearMap.star_eq_adjoint, hu, hinv, sub_self, mul_zero]
  obtain ⟨c, hne, u, hu, hm⟩ := moved
  refine ⟨eigenspace (T : E →ₗ[ℂ] E) c,
    ContinuousLinearMap.finite_dimensional_eigenspace hc c hne, ?_, u, hu, hm⟩
  intro a y hy
  have hy' : T y = c • y := mem_eigenspace_iff.mp hy
  apply mem_eigenspace_iff.mpr
  change T (π a y) = _
  rw [← mul_apply_eq_comp, ht, mul_apply_eq_comp, hy', map_smul]

omit [CompleteSpace E] in
private theorem restrict_space [TopologicalSpace H] (π : H →* (E →L[ℂ] E))
    (hc : ∀ v, Continuous fun a ↦ π a v)
    (V : Submodule ℂ E) [FiniteDimensional ℂ V]
    (hi : ∀ a, ∀ u ∈ V, π a u ∈ V)
    (x : H) {u : E} (hu : u ∈ V) (hm : π x u ≠ u) :
    ∃ ρ : H →* (V →L[ℂ] V), Continuous ρ ∧ ρ x ≠ 1 := by
  let ρ : H →* (V →L[ℂ] V) :=
    { toFun := fun a ↦ (π a).restrict (hi a)
      map_one' := by
        ext v : 1
        apply Subtype.ext
        change π 1 v.val = v.val
        rw [map_one, one_apply_eq_self]
      map_mul' := by
        intro a b
        ext v : 1
        apply Subtype.ext
        change π (a * b) v.val = π a (π b v.val)
        rw [map_mul, mul_apply_eq_comp] }
  refine ⟨ρ, continuous_clm_apply.mpr (fun v ↦ (hc v.val).subtype_mk _), ?_⟩
  exact fun he ↦ hm (congrArg Subtype.val (DFunLike.congr_fun he (⟨u, hu⟩ : V)))

end Spectrum

section Detection

variable {H D : Type} [Group H] [NormedRing D] [NormedAlgebra ℝ D]

/-- A homomorphism into a real normed algebra with image close to one is trivial. -/
theorem trivial_of_small_image (ρ : H →* D) (h : ∀ x, ‖ρ x - 1‖ < (1 / 2 : ℝ))
    (x : H) : ρ x = 1 := by
  let f (y : H) := ‖ρ y - 1‖
  have hb : BddAbove (range f) :=
    ⟨1 / 2, by rintro _ ⟨y, rfl⟩; exact (h y).le⟩
  have hsup : (⨆ y, f y) ≤ (2 / 3 : ℝ) * ⨆ y, f y := by
    apply ciSup_le
    intro y
    have he : ρ (y * y) - 1 - (ρ y - 1) * (ρ y - 1) = (2 : ℝ) • (ρ y - 1) := by
      rw [map_mul, two_smul]
      noncomm_ring
    have hn := norm_sub_le (ρ (y * y) - 1) ((ρ y - 1) * (ρ y - 1))
    rw [he, norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)] at hn
    have hd : ‖ρ (y * y) - 1‖ ≤ ⨆ y, f y := le_ciSup hb (y * y)
    change ‖ρ y - 1‖ ≤ _
    nlinarith [norm_mul_le (ρ y - 1) (ρ y - 1), h y, norm_nonneg (ρ y - 1)]
  have hx : ‖ρ x - 1‖ ≤ ⨆ y, f y := le_ciSup hb x
  exact sub_eq_zero.mp (norm_eq_zero.mp (by linarith [norm_nonneg (ρ x - 1)]))

private theorem detector_of_rep [TopologicalSpace H]
    (ρ : H →* D) (hc : Continuous ρ) (x : H) (hx : ρ x ≠ 1) :
    ∃ W : Set H, IsOpen W ∧ 1 ∈ W ∧ ∃ N : Subgroup H, N.Normal ∧
      IsClosed (N : Set H) ∧ x ∉ N ∧ (N : Set H) ⊆ W ∧
      ∀ K : Subgroup H, (K : Set H) ⊆ W → K ≤ N := by
  let W := {y | ‖ρ y - 1‖ < (1 / 2 : ℝ)}
  refine ⟨W, isOpen_lt (hc.sub continuous_const).norm continuous_const,
    by norm_num [W], ρ.ker, inferInstance, isClosed_eq hc continuous_const, hx, ?_, ?_⟩
  · intro y hy
    have he := MonoidHom.mem_ker.mp hy
    norm_num [W, he]
  · intro K hK y hy
    exact trivial_of_small_image (ρ.comp K.subtype)
      (fun z ↦ hK z.property) (⟨y, hy⟩ : K)

end Detection

/-- A compact group has a closed normal subgroup missing `x` that contains every
subgroup lying in a suitable open neighborhood of that normal subgroup. -/
theorem compact_detector {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [CompactSpace H] [T2Space H] (x : H) (hx : x ≠ 1) :
    ∃ W : Set H, IsOpen W ∧ 1 ∈ W ∧ ∃ N : Subgroup H, N.Normal ∧
      IsClosed (N : Set H) ∧ x ∉ N ∧ (N : Set H) ⊆ W ∧
      ∀ K : Subgroup H, (K : Set H) ⊆ W → K ≤ N := by
  let : MeasurableSpace H := borel H
  have : BorelSpace H := ⟨rfl⟩
  let μ : Measure H := Measure.haar
  obtain ⟨v, hv⟩ := moved_regular μ x hx
  obtain ⟨T, hc, hs, hn, ht⟩ := compact_commutant μ _ (sub_ne_zero.mpr hv)
  obtain ⟨V, _, hi, u, hu, hm⟩ := moved_space (translation μ) (translation_star μ)
    T hc hs ht x v hn
  obtain ⟨ρ, hr, he⟩ := restrict_space (translation μ) (continuous_translation μ)
    V hi x hu hm
  exact detector_of_rep (D := V →L[ℂ] V) ρ hr x he

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
