/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0446.Counting
public import TopologyByExample.OpenProblems.Solutions.TbeOp3216.Linear
public import Mathlib.Analysis.Normed.Operator.Banach
public import Mathlib.Topology.TietzeExtension

/-!
# `βℕ` is not `l`-equivalent to a compactum with a convergent sequence

Open Problem 4.4.12 of Tkachuk's *A `C_p`-Theory Problem Book*, Volume 4 (as catalogued) asks
whether every infinite compact Hausdorff space is `l`-equivalent to a compact Hausdorff space
containing a nontrivial convergent sequence. We show that `βℕ` is not: if `Y` is compact Hausdorff
with an injective convergent sequence, there is no linear homeomorphism `C_p(βℕ) ≃ C_p(Y)`.

Let `h` be such a map and let `s n → y` in `Y` with the `s n` distinct and different from `y`.

* By the closed graph theorem, `h` and its inverse are bounded for the supremum norms.
* Tietze's theorem and tent functions give continuous `ψ n : Y → [0, 1]` with pairwise disjoint
  supports, `ψ n (s n) = 1` and `ψ n y = 0`. Finite sums of the `ψ n` have norm at most `1`.
* Put `u k = h⁻¹ (ψ k)` and `lam n g = (h g) (s n) - (h g) y`. Then `lam n (u k) = δ_{kn}`, the
  `lam n` are uniformly bounded and tend to `0` pointwise, and each value `(h⁻¹ f) (m)` depends
  only on the values of `f` on a finite set, so the `u k` are point-finite on `ℕ`.

Such a system cannot exist in `C(βℕ)` (`not_exists_biorthogonal`). This is the classical
phenomenon that `c₀` is not complemented in `ℓ_∞ = C(βℕ)` (Phillips 1940), proved here by
Whitley's almost disjoint family argument (1966); equivalently, `C(βℕ)` is a Grothendieck space
(Grothendieck 1953) while `C(Y)` contains a complemented copy of `c₀`. That `C_p(βℕ)` has no
quotient isomorphic to `c₀` with the product topology is stated by Banakh, Kąkol and Śliwa
(2019). No novelty is claimed.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0446

open Set Filter Topology TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.TkachukCpVol4
open TopologyByExample.OpenProblems.Solutions.TbeOp3216

section Bumps

/-- Tents `tent (2 ^ n * t - 4)` with different indices have disjoint supports. -/
theorem tent_disjoint_aux {n m : ℕ} (hnm : n < m) {t : ℝ} (hn : tent (2 ^ n * t - 4) ≠ 0)
    (hm : tent (2 ^ m * t - 4) ≠ 0) : False := by
  obtain ⟨h1, -⟩ := abs_lt.1 (abs_lt_one_of_tent_ne_zero hn)
  obtain ⟨-, h2⟩ := abs_lt.1 (abs_lt_one_of_tent_ne_zero hm)
  have hpow : (2 : ℝ) ^ (n + 1) ≤ 2 ^ m := pow_le_pow_right₀ (by norm_num) hnm
  rw [pow_succ] at hpow
  have h2n : (0 : ℝ) < 2 ^ n := by positivity
  have ht : 0 < t := by
    by_contra hneg
    nlinarith [mul_nonneg h2n.le (not_lt.1 hneg |> neg_nonneg.2)]
  nlinarith [mul_le_mul_of_nonneg_right hpow ht.le]

variable {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]

/-- Along an injective sequence converging to a point outside it, a compact Hausdorff space has
continuous functions `ψ n` with values in `[0, 1]` and pairwise disjoint supports, with
`ψ n (s n) = 1` and `ψ n y = 0`. -/
theorem exists_bumps {s : ℕ → Y} {y : Y} (hs : Function.Injective s) (hy : ∀ n, s n ≠ y)
    (hlim : Tendsto s atTop (𝓝 y)) :
    ∃ ψ : ℕ → C(Y, ℝ), (∀ n, ψ n (s n) = 1) ∧ (∀ n, ψ n y = 0) ∧
      (∀ n z, 0 ≤ ψ n z ∧ ψ n z ≤ 1) ∧ ∀ n m z, ψ n z ≠ 0 → ψ m z ≠ 0 → n = m := by
  let e : OnePoint ℕ → Y := fun p => p.elim y s
  have he : Continuous e := by
    rw [OnePoint.continuous_iff_from_nat]
    simpa [e] using hlim
  have hinj : Function.Injective e := by
    intro p q hpq
    induction p using OnePoint.rec with
    | infty =>
      induction q using OnePoint.rec with
      | infty => rfl
      | coe b => exact absurd hpq.symm (by simpa [e] using hy b)
    | coe a =>
      induction q using OnePoint.rec with
      | infty => exact absurd hpq (by simpa [e] using hy a)
      | coe b => exact congrArg _ (hs (by simpa [e] using hpq))
  let f₀ : OnePoint ℕ → ℝ := fun p => p.elim 0 fun n => 4 * (1 / 2 : ℝ) ^ n
  have hf₀ : Continuous f₀ := by
    rw [OnePoint.continuous_iff_from_nat]
    have := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num)
      (by norm_num)).const_mul 4
    simpa [f₀] using this
  obtain ⟨d, hd⟩ := ContinuousMap.exists_extension' (he.isClosedEmbedding hinj) ⟨f₀, hf₀⟩
  have hds : ∀ n, d (s n) = 4 * (1 / 2 : ℝ) ^ n := fun n => by
    simpa [e, f₀] using congrFun hd (n : OnePoint ℕ)
  have hdy : d y = 0 := by simpa [e, f₀] using congrFun hd OnePoint.infty
  refine ⟨fun n => ⟨fun z => tent (2 ^ n * d z - 4),
    continuous_tent.comp ((continuous_const.mul d.continuous).sub continuous_const)⟩,
    fun n => ?_, fun n => ?_, fun n z => ⟨le_max_left _ _, ?_⟩, fun n m z hn hm => ?_⟩
  · have h1 : (2 : ℝ) ^ n * (1 / 2) ^ n = 1 := by rw [← mul_pow]; norm_num
    have h2 : (2 : ℝ) ^ n * d (s n) - 4 = 0 := by rw [hds]; linear_combination 4 * h1
    change tent (2 ^ n * d (s n) - 4) = 1
    rw [h2, tent_zero]
  · change tent (2 ^ n * d y - 4) = 0
    rw [hdy]
    norm_num [tent]
  · exact max_le zero_le_one (by linarith [abs_nonneg (2 ^ n * d z - 4)])
  · by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact tent_disjoint_aux h hn hm
    · exact tent_disjoint_aux h hm hn

end Bumps

section Transfer

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A linear map of `C_p` spaces, as a linear map between the spaces of continuous functions. -/
def cpLinearMap (φ : CpSpace X → CpSpace Y) (hφ : IsLinearCp φ) : C(X, ℝ) →ₗ[ℝ] C(Y, ℝ) where
  toFun f := ⟨(φ ⟨f, f.continuous⟩).val, (φ ⟨f, f.continuous⟩).property⟩
  map_add' f g := ContinuousMap.ext fun y => hφ.1 ⟨f, f.continuous⟩ ⟨g, g.continuous⟩ y
  map_smul' c f := ContinuousMap.ext fun y => hφ.2 c ⟨f, f.continuous⟩ y

/-- Closed graph theorem: a pointwise continuous linear map of `C_p` spaces over compact spaces
is continuous for the supremum norms. -/
theorem continuous_cpLinearMap [CompactSpace X] [CompactSpace Y] (φ : CpSpace X → CpSpace Y)
    (hφ : IsLinearCp φ) (hc : Continuous φ) : Continuous (cpLinearMap φ hφ) := by
  refine LinearMap.continuous_of_seq_closed_graph _ fun v f g hv hg => ?_
  ext y
  have hcp : Continuous fun k : C(X, ℝ) => (⟨k, k.continuous⟩ : CpSpace X) :=
    Continuous.subtype_mk (continuous_pi fun x => continuous_eval_const x) _
  have h1 : Tendsto (fun n => (φ ⟨v n, (v n).continuous⟩).val y) atTop
      (𝓝 ((φ ⟨f, f.continuous⟩).val y)) :=
    (((continuous_apply y).comp continuous_subtypeVal).comp (hc.comp hcp)).tendsto f |>.comp hv
  have h2 : Tendsto (fun n => cpLinearMap φ hφ (v n) y) atTop (𝓝 (g y)) :=
    ((continuous_eval_const y).tendsto g).comp hg
  exact tendsto_nhds_unique h2 h1

/-- A pointwise continuous linear map of `C_p` spaces over compact spaces is bounded for the
supremum norms. -/
theorem exists_bound_cpLinearMap [CompactSpace X] [CompactSpace Y] (φ : CpSpace X → CpSpace Y)
    (hφ : IsLinearCp φ) (hc : Continuous φ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ f, ‖cpLinearMap φ hφ f‖ ≤ C * ‖f‖ :=
  let L : C(X, ℝ) →L[ℝ] C(Y, ℝ) := ⟨cpLinearMap φ hφ, continuous_cpLinearMap φ hφ hc⟩
  ⟨‖L‖, L.opNorm_nonneg, fun f => L.le_opNorm f⟩

/-- A value of a pointwise continuous linear map of `C_p` spaces depends only on the values of
the argument on a finite set. -/
theorem exists_finset_eq_zero (φ : CpSpace X → CpSpace Y) (hφ : IsLinearCp φ)
    (hc : Continuous φ) (y : Y) :
    ∃ F : Finset X, ∀ f : CpSpace X, (∀ x ∈ F, f.val x = 0) → (φ f).val y = 0 := by
  obtain ⟨I, δ, hδ, hI⟩ := hφ.isPointwiseUniformContinuous hc {y} 1 one_pos
  refine ⟨I, fun f hf => ?_⟩
  by_contra hne
  have := hI (linSmul ((φ f).val y)⁻¹ f) linZero (fun x hx => by simpa [linSmul, linZero, hf x hx])
    y (by simp)
  rw [hφ.2, hφ.map_zero] at this
  simp [linZero, inv_mul_cancel₀ hne] at this

end Transfer

section Main

/-- `βℕ` is not `l`-equivalent to any compact Hausdorff space containing a nontrivial convergent
sequence. -/
theorem not_areLEquivalent_betaNat {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    (hY : HasNontrivialConvergentSequence Y) : ¬ AreLEquivalent (Ultrafilter ℕ) Y := by
  rintro ⟨h, hl⟩
  have hlin : IsLinearCp h.toEquiv := hl
  have hlin' : IsLinearCp h.toEquiv.symm := hlin.symm
  obtain ⟨s₀, y, hs₀, hlim₀⟩ := hY.out
  obtain ⟨s, hs, hsy, hlim⟩ : ∃ s : ℕ → Y, Function.Injective s ∧ (∀ n, s n ≠ y) ∧
      Tendsto s atTop (𝓝 y) := by
    by_cases hex : ∃ n₀, s₀ n₀ = y
    · obtain ⟨n₀, hn₀⟩ := hex
      refine ⟨fun n => s₀ (n + (n₀ + 1)), fun a b hab => ?_, fun n hn => ?_, ?_⟩
      · exact Nat.add_right_cancel (hs₀ hab)
      · have := hs₀ (hn.trans hn₀.symm)
        omega
      · exact hlim₀.comp (tendsto_add_atTop_nat _)
    · exact ⟨s₀, hs₀, fun n hn => hex ⟨n, hn⟩, hlim₀⟩
  obtain ⟨ψ, hψ1, hψy, hψ01, hψd⟩ := exists_bumps hs hsy hlim
  obtain ⟨CS, hCS0, hCS⟩ := exists_bound_cpLinearMap h.toEquiv hlin h.continuous
  obtain ⟨CT, hCT0, hCT⟩ := exists_bound_cpLinearMap h.toEquiv.symm hlin' h.symm.continuous
  set S := cpLinearMap h.toEquiv hlin
  set T := cpLinearMap h.toEquiv.symm hlin'
  have hST : ∀ f, S (T f) = f := fun f => ContinuousMap.ext fun z =>
    congrFun (congrArg Subtype.val (h.apply_symm_apply (⟨f, f.continuous⟩ : CpSpace Y))) z
  let lam : ℕ → C(Ultrafilter ℕ, ℝ) →ₗ[ℝ] ℝ := fun n =>
    { toFun := fun g => S g (s n) - S g y
      map_add' := fun g g' => by
        simp only [map_add, ContinuousMap.add_apply]
        ring
      map_smul' := fun c g => by
        simp only [map_smul, ContinuousMap.smul_apply, smul_eq_mul, RingHom.id_apply]
        ring }
  refine not_exists_biorthogonal lam (fun k => T (ψ k)) (2 * CS) CT (by positivity)
    (fun n g => ?_) (fun g => ?_) (fun n k => ?_) (fun m => ?_) fun K m => ?_
  · have h1 := (S g).norm_coe_le_norm (s n)
    have h2 := (S g).norm_coe_le_norm y
    rw [Real.norm_eq_abs] at h1 h2
    have h3 := hCS g
    calc |lam n g| = |S g (s n) - S g y| := rfl
      _ ≤ |S g (s n)| + |S g y| := abs_sub _ _
      _ ≤ 2 * CS * ‖g‖ := by linarith
  · have h0 := (((S g).continuous.tendsto y).comp hlim).sub_const (S g y)
    rw [sub_self] at h0
    exact h0
  · change S (T (ψ k)) (s n) - S (T (ψ k)) y = _
    rw [hST, hψy, sub_zero]
    split_ifs with hkn
    · rw [hkn, hψ1]
    · by_contra hne
      exact hkn (hψd k n (s n) hne (by rw [hψ1]; exact one_ne_zero))
  · obtain ⟨F, hF⟩ := exists_finset_eq_zero h.toEquiv.symm hlin' h.symm.continuous (pure m)
    have hsub : {k | T (ψ k) (pure m) ≠ 0} ⊆ ⋃ z ∈ F, {k | ψ k z ≠ 0} := by
      intro k hk
      by_contra hnot
      refine hk (hF ⟨ψ k, (ψ k).continuous⟩ fun z hz => ?_)
      by_contra hne
      exact hnot (mem_iUnion₂.2 ⟨z, hz, hne⟩)
    refine (F.finite_toSet.biUnion fun z _ => Set.Subsingleton.finite ?_).subset hsub
    intro a ha b hb
    exact hψd a b z ha hb
  · have hnorm : ‖∑ k ∈ K, ψ k‖ ≤ 1 := by
      refine (ContinuousMap.norm_le _ zero_le_one).2 fun z => ?_
      rw [ContinuousMap.coe_sum, Finset.sum_apply, Real.norm_eq_abs]
      by_cases hex : ∃ k₀ ∈ K, ψ k₀ z ≠ 0
      · obtain ⟨k₀, hk₀, hne⟩ := hex
        rw [Finset.sum_eq_single_of_mem k₀ hk₀ fun b _ hb => by
          by_contra hne'
          exact hb (hψd b k₀ z hne' hne)]
        exact abs_le.2 ⟨by linarith [(hψ01 k₀ z).1], (hψ01 k₀ z).2⟩
      · push Not at hex
        rw [Finset.sum_eq_zero hex]
        simp
    have heq : ∑ k ∈ K, T (ψ k) (pure m) = T (∑ k ∈ K, ψ k) (pure m) := by
      rw [map_sum, ContinuousMap.coe_sum, Finset.sum_apply]
    have h1 := (T (∑ k ∈ K, ψ k)).norm_coe_le_norm (pure m)
    rw [Real.norm_eq_abs] at h1
    change |∑ k ∈ K, T (ψ k) (pure m)| ≤ CT
    rw [heq]
    calc |T (∑ k ∈ K, ψ k) (pure m)| ≤ ‖T (∑ k ∈ K, ψ k)‖ := h1
      _ ≤ CT * ‖∑ k ∈ K, ψ k‖ := hCT _
      _ ≤ CT * 1 := mul_le_mul_of_nonneg_left hnorm hCT0
      _ = CT := mul_one _

/-- **TBE-OP-0446** (Tkachuk, *A `C_p`-Theory Problem Book* Vol. 4, Open Problem 4.4.12, as
catalogued): not every infinite compact Hausdorff space is `l`-equivalent to a compact Hausdorff
space containing a nontrivial convergent sequence. The space `βℕ` is a counterexample. -/
theorem not_compactLEquivToCompactWithConvergentSeq :
    ¬ CompactLEquivToCompactWithConvergentSeq := by
  intro H
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective _ Ultrafilter.pure_injective
  obtain ⟨Y, _, -, _, _, hseq, hl⟩ :=
    H (Ultrafilter ℕ) inferInstance inferInstance inferInstance inferInstance
  exact not_areLEquivalent_betaNat hseq hl

end Main

end TopologyByExample.OpenProblems.Solutions.TbeOp0446
