/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.NumberTheory.Padics.PadicIntegers
public import Mathlib.NumberTheory.Padics.ProperSpace
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# The translation `x ↦ x + 1` of the `2`-adic integers is not linearizable

We disprove `PearlTopologyProceedings1.PearlH02CompactFiniteDimIsometryLinearizes`, the question
(Janos, problem H2 of Pearl's *Problems from Topology Proceedings*) whether every surjective
isometry `f` of a compact finite-dimensional metric space `X` admits a topological embedding
`i : X → ℝᵐ` and a linear map `L` of `ℝᵐ` with `L ∘ i = i ∘ f`.

The counterexample is the compact, zero-dimensional group `ℤ₂` of `2`-adic integers with the
isometry `f x = x + 1`.

## Proof

Suppose `i` and `L` exist. Then `Lⁿ (i x) = i (x + n)` for all `n`, so `L` maps the span `V` of
the image of `i` into itself. Write `A` for the restriction of `L` to `V` and
`Bⱼ = A^(2^j) - 1`, an operator on the finite-dimensional normed space `V`.

* Since `2^j → 0` in `ℤ₂`, the vectors `Bⱼ (i x) = i (x + 2^j) - i x` tend to `0`; choosing a
  basis of `V` among the points of `i(X)` gives `‖Bⱼ‖ → 0`.
* `B_{j+1} = 2 Bⱼ + Bⱼ²`, so `‖B_{j+1}‖ ≥ ‖Bⱼ‖ (2 - ‖Bⱼ‖) ≥ ‖Bⱼ‖` as long as `‖Bⱼ‖ ≤ 1`.

Taking `k` with `‖Bⱼ‖ ≤ 1` for all `j ≥ k`, the norms `‖Bⱼ‖` (`j ≥ k`) are nondecreasing and tend
to `0`, so `B_k = 0`. Then `i (x + 2^k) = i x`, and injectivity of `i` gives `2^k = 0` in `ℤ₂`,
which is false. The argument is the no-small-subgroups property of linear groups, specialised to
the closure of the powers of `f`, which is a copy of `ℤ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4299

/-- The `2`-adic integers form a zero-dimensional space: metric balls are clopen. -/
instance zeroDimensionalSpace_padicInt : ZeroDimensionalSpace ℤ_[2] := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  refine fun x ↦ ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨s, ⟨hs, hx⟩, hst⟩ ↦
    Filter.mem_of_superset (hs.isOpen.mem_nhds hx) hst⟩⟩
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 ht
  exact ⟨Metric.ball x ε, ⟨IsUltrametricDist.isClopen_ball x ε, Metric.mem_ball_self hε⟩, hball⟩

/-- The `2`-adic integers have covering dimension `0`. -/
theorem coveringDimLe_zero_padicInt : CoveringDimLe 0 ℤ_[2] := by
  intro k U hUo hUcov
  obtain ⟨V, hVo, hVU, hVcov, hord⟩ :=
    TopologyByExample.PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := ℤ_[2])
      k U hUo hUcov
  exact ⟨k, V, fun j ↦ ⟨hVo j, j, hVU j⟩, hVcov, hord⟩

/-- No topological embedding of `ℤ₂` into a Euclidean space conjugates `x ↦ x + 1` to a linear
map. -/
theorem not_linearizable {m : ℕ} (i : ℤ_[2] → (Fin m → ℝ)) (hi : Continuous i)
    (hinj : Injective i) (L : (Fin m → ℝ) →ₗ[ℝ] (Fin m → ℝ)) (hL : ∀ x, L (i x) = i (x + 1)) :
    False := by
  classical
  -- Powers of `L` act on the image of `i` by translation.
  have hpow : ∀ (n : ℕ) (x : ℤ_[2]), (L ^ n) (i x) = i (x + n) := by
    intro n
    induction n with
    | zero => intro x; simp
    | succ n ih =>
      intro x
      rw [pow_succ', mul_apply_eq_comp, ih, hL]
      push_cast
      ring_nf
  -- A basis of the span of the image, made of points of the image.
  obtain ⟨κ, a, -, hspan, hli⟩ := exists_linearIndependent' ℝ i
  have : Finite κ := hli.finite
  let : Fintype κ := Fintype.ofFinite κ
  set V : Submodule ℝ (Fin m → ℝ) := Submodule.span ℝ (range (i ∘ a)) with hV
  have hmemV : ∀ x, i x ∈ V := fun x ↦ by
    rw [hspan]; exact Submodule.subset_span (mem_range_self x)
  have hmaps : ∀ v ∈ V, L v ∈ V := by
    intro v hv
    rw [hspan] at hv ⊢
    induction hv using Submodule.span_induction with
    | mem w hw =>
      obtain ⟨x, rfl⟩ := hw
      rw [hL]; exact Submodule.subset_span (mem_range_self _)
    | zero => simp
    | add u w _ _ hu hw => rw [map_add]; exact add_mem hu hw
    | smul c u _ hu => rw [map_smul]; exact Submodule.smul_mem _ c hu
  let A : V →ₗ[ℝ] V := L.restrict hmaps
  have hApow : ∀ (n : ℕ) (w : V), ((A ^ n) w : Fin m → ℝ) = (L ^ n) (w : Fin m → ℝ) := by
    intro n
    induction n with
    | zero => intro w; simp
    | succ n ih =>
      intro w
      rw [pow_succ', mul_apply_eq_comp, pow_succ', mul_apply_eq_comp, ← ih]
      rfl
  let toC : (V →ₗ[ℝ] V) → (V →L[ℝ] V) := fun g ↦ LinearMap.toContinuousLinearMap g
  have htoC_mul : ∀ g h : V →ₗ[ℝ] V, toC (g * h) = toC g * toC h := fun _ _ ↦ rfl
  have htoC_add : ∀ g h : V →ₗ[ℝ] V, toC (g + h) = toC g + toC h := fun _ _ ↦ by
    simp [toC]
  let D : ℕ → V →ₗ[ℝ] V := fun j ↦ A ^ (2 ^ j) - 1
  let B : ℕ → V →L[ℝ] V := fun j ↦ toC (D j)
  -- The doubling identity `B (j + 1) = B j + B j + B j * B j`.
  have hrec : ∀ j, B (j + 1) = B j + B j + B j * B j := by
    intro j
    have hD : D (j + 1) = D j + D j + D j * D j := by
      simp only [D, pow_succ, pow_mul]
      noncomm_ring
    simp only [B, hD, htoC_add, htoC_mul]
  -- Hence `‖B (j + 1)‖ ≥ ‖B j‖` whenever `‖B j‖ ≤ 1`.
  have hgrow : ∀ j, ‖B j‖ ≤ 1 → ‖B j‖ ≤ ‖B (j + 1)‖ := by
    intro j hj
    have h1 : ‖B j + B j‖ = 2 * ‖B j‖ := by rw [← two_smul ℝ (B j), norm_smul]; norm_num
    have h2 : ‖B j * B j‖ ≤ ‖B j‖ * ‖B j‖ := norm_mul_le _ _
    have h3 : ‖B j + B j‖ - ‖B j * B j‖ ≤ ‖B j + B j + B j * B j‖ := by
      have := norm_sub_norm_le (B j + B j + B j * B j) (B j * B j)
      have h4 : ‖B j + B j‖ ≤ ‖B j + B j + B j * B j‖ + ‖B j * B j‖ := by
        calc ‖B j + B j‖ = ‖(B j + B j + B j * B j) + -(B j * B j)‖ := by abel_nf
          _ ≤ _ := by rw [← norm_neg (B j * B j)]; exact norm_add_le _ _
      linarith
    rw [hrec]
    nlinarith [norm_nonneg (B j)]
  -- `B j → 0`.
  have h2pow : Tendsto (fun j : ℕ ↦ (2 : ℤ_[2]) ^ j) atTop (𝓝 0) := by
    apply tendsto_pow_atTop_nhds_zero_of_norm_lt_one
    have := PadicInt.norm_p (p := 2)
    norm_num at this ⊢
    rw [this]; norm_num
  have hBapply : ∀ (j : ℕ) (x : ℤ_[2]),
      ((B j ⟨i x, hmemV x⟩ : V) : Fin m → ℝ) = i (x + 2 ^ j) - i x := by
    intro j x
    change (((A ^ (2 ^ j) - 1 : V →ₗ[ℝ] V)) ⟨i x, hmemV x⟩ : Fin m → ℝ) = _
    rw [LinearMap.sub_apply, Submodule.coe_sub, hApow, hpow]
    push_cast
    rfl
  have hBpt : ∀ x, Tendsto (fun j ↦ ‖B j ⟨i x, hmemV x⟩‖) atTop (𝓝 0) := by
    intro x
    have hcont : Tendsto (fun j : ℕ ↦ i (x + 2 ^ j) - i x) atTop (𝓝 (i x - i x)) := by
      refine Tendsto.sub_const ?_ _
      refine (hi.tendsto x).comp ?_
      simpa using (tendsto_const_nhds (x := x)).add h2pow
    rw [sub_self] at hcont
    have := hcont.norm
    simp only [norm_zero] at this
    refine this.congr fun j ↦ ?_
    rw [← hBapply]; rfl
  let bas := Module.Basis.span hli
  have hbas : ∀ l, bas l = ⟨i (a l), hmemV (a l)⟩ := fun l ↦ by
    simp [bas]
  set K := Fintype.card κ • ‖bas.equivFunL.toContinuousLinearMap‖ with hK
  have hBle : ∀ j, ‖B j‖ ≤ K * ∑ l, ‖B j (bas l)‖ := fun j ↦
    bas.opNorm_le (Finset.sum_nonneg fun l _ ↦ norm_nonneg _)
      fun l ↦ Finset.single_le_sum (f := fun l ↦ ‖B j (bas l)‖)
        (fun l _ ↦ norm_nonneg _) (Finset.mem_univ l)
  have hBto : Tendsto (fun j ↦ ‖B j‖) atTop (𝓝 0) := by
    have hsum : Tendsto (fun j ↦ K * ∑ l, ‖B j (bas l)‖) atTop (𝓝 (K * ∑ _l : κ, 0)) := by
      refine Tendsto.const_mul _ (tendsto_finsetSum _ fun l _ ↦ ?_)
      rw [hbas]; exact hBpt (a l)
    simp only [Finset.sum_const_zero, mul_zero] at hsum
    exact squeeze_zero (fun _ ↦ norm_nonneg _) hBle hsum
  -- Conclusion.
  obtain ⟨k, hk⟩ := eventually_atTop.1 (hBto.eventually (ge_mem_nhds zero_lt_one))
  have hmono : ∀ n, ‖B k‖ ≤ ‖B (k + n)‖ := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => exact ih.trans (hgrow _ (hk _ (by omega)))
  have hBk : ‖B k‖ = 0 := by
    by_contra hne
    have hpos : 0 < ‖B k‖ := lt_of_le_of_ne (norm_nonneg _) (Ne.symm hne)
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hBto.eventually (gt_mem_nhds hpos))
    have := hmono N
    have := hN (k + N) (by omega)
    linarith
  have hzero : i (0 + 2 ^ k) - i 0 = 0 := by
    rw [← hBapply, norm_eq_zero.1 hBk]; rfl
  have heq : (0 : ℤ_[2]) + 2 ^ k = 0 := hinj (sub_eq_zero.1 hzero)
  rw [zero_add] at heq
  exact pow_ne_zero k two_ne_zero heq

/-- Janos's linearization problem has a negative answer: the translation `x ↦ x + 1` of the
`2`-adic integers is a surjective isometry of a compact zero-dimensional metric space that is
not conjugate to a linear map under any embedding into a Euclidean space. -/
theorem disproved :
    ¬ PearlTopologyProceedings1.PearlH02CompactFiniteDimIsometryLinearizes := by
  intro h
  obtain ⟨m, i, L, hemb, hadd, hsmul, hcomm⟩ :=
    h ℤ_[2] (· + 1) 0 inferInstance coveringDimLe_zero_padicInt
      (IsometryEquiv.addRight (1 : ℤ_[2])).isometry (Equiv.addRight (1 : ℤ_[2])).surjective
  let L' : (Fin m → ℝ) →ₗ[ℝ] (Fin m → ℝ) :=
    { toFun := L, map_add' := hadd, map_smul' := hsmul }
  exact not_linearizable i hemb.continuous hemb.injective L' hcomm

end TopologyByExample.OpenProblems.Solutions.TbeOp4299
