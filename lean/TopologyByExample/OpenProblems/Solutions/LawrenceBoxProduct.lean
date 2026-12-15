/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Solutions.BoxAndShiftImplications
public import TopologyByExample.Theorems.Lawrence.Main
public import TopologyByExample.Theorems.BoxProduct.Basic

/-!
# Lawrence's theorem on box products of `ω + 1`

L. B. Lawrence (Trans. Amer. Math. Soc. 348 (1996) 187–203) proved in ZFC that the box product
of `ω₁` copies of `ω + 1` is not normal, and that if `2 ^ ℵ₁ = 𝔠` then its `Σ`-product (the
functions equal to `∞` on all but countably many coordinates) is not normal either. Both results
are proved in `TopologyByExample.Lawrence`; this file applies them to the catalogue statements.

* TBE-OP-0268 (normality of `□(ω+1)^{ω₁}`) is refuted.
* TBE-OP-1698 (paracompactness of `□(ω+1)^{ω₁}`) is refuted, since a paracompact Hausdorff
  space is normal.
* TBE-OP-1258 (a paracompact box product of uncountably many non-discrete locally compact
  metrizable spaces) is refuted: such a box product contains a closed copy of the box product of
  `ℵ₁` copies of `ω + 1`, which is not normal.
* TBE-OP-2960 (non-normality of the `Σ`-product) is proved under `2 ^ ℵ₁ = 𝔠`.
* TBE-OP-3404 (paracompactness of the `Σ`-product) is refuted under `2 ^ ℵ₁ = 𝔠`. That
  hypothesis contradicts CH, so this does not address the source's question of whether CH
  implies that the `Σ`-product is paracompact.

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Function Filter Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.LawrenceBoxProduct

/-- TBE-OP-0268, refuted (Lawrence): the box product of `ω₁` copies of `ω + 1` is not normal. -/
public theorem not_op0268 : ¬ SetTheoreticFlagship.BoxOmegaPlusOneOmegaOneNormal :=
  Lawrence.not_normalSpace_box_omegaPlusOne

/-- TBE-OP-1698, refuted: the box product of `ω₁` copies of `ω + 1` is not paracompact, since it
is Hausdorff and not normal. -/
public theorem not_op1698 : ¬ Opit1SetTheoretic.RudinBoxOmegaPlusOneOmegaOneParacompact :=
  fun h => not_op0268 (BoxAndShiftImplications.box_normal_of_paracompact h)

/-- A non-isolated point of a metrizable space is the limit of a convergent injective sequence
of other points; the resulting map from `ω + 1` is a closed embedding. -/
public theorem exists_isClosedEmbedding_onePoint_nat {X : Type*} [TopologicalSpace X]
    [MetrizableSpace X] (hX : ¬ DiscreteTopology X) :
    ∃ e : OnePoint ℕ → X, IsClosedEmbedding e := by
  let := TopologicalSpace.metrizableSpaceMetric X
  simp only [discreteTopology_iff_isOpen_singleton, Metric.isOpen_iff] at hX
  push Not at hX
  obtain ⟨b, a, hab, ha⟩ := hX
  obtain rfl : a = b := hab
  have hex : ∀ y : {y : X // y ≠ a}, ∃ z : {y : X // y ≠ a}, dist z.val a < dist y.val a / 2 := by
    intro y
    have hy : 0 < dist y.val a / 2 := half_pos (dist_pos.2 y.property)
    obtain ⟨z, hz, hza⟩ := not_subset.1 (ha _ hy)
    exact ⟨⟨z, hza⟩, hz⟩
  choose F hF using hex
  obtain ⟨y₀, hy₀, hy₀a⟩ := not_subset.1 (ha 1 one_pos)
  let s : ℕ → X := fun n => (F^[n] ⟨y₀, hy₀a⟩).val
  have hsucc (n : ℕ) : dist (s (n + 1)) a < dist (s n) a / 2 := by
    simp only [s, iterate_succ_apply']
    exact hF _
  have hbound (n : ℕ) : dist (s n) a ≤ dist y₀ a / 2 ^ n := by
    induction n with
    | zero => simp [s]
    | succ n ih =>
      rw [pow_succ, ← div_div]
      exact (hsucc n).le.trans (div_le_div_of_nonneg_right ih zero_le_two)
  have hne (n : ℕ) : s n ≠ a := (F^[n] ⟨y₀, hy₀a⟩).property
  have hanti : StrictAnti fun n => dist (s n) a := strictAnti_nat_of_succ_lt fun n =>
    (hsucc n).trans (half_lt_self (dist_pos.2 (hne n)))
  have hs_inj : Injective s := fun m n hmn => hanti.injective (by simp only [hmn])
  have hlim : Tendsto s atTop (𝓝 a) := by
    rw [tendsto_iff_dist_tendsto_zero]
    refine squeeze_zero (fun n => dist_nonneg) hbound ?_
    simp_rw [div_eq_mul_inv, ← inv_pow]
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 2⁻¹)
      (by norm_num)).const_mul (dist y₀ a)
  let e : OnePoint ℕ → X := fun x => OnePoint.elim x a s
  have he : Continuous e := (OnePoint.continuous_iff_from_nat e).2 hlim
  refine ⟨e, he.isClosedEmbedding ?_⟩
  intro x y hxy
  induction x using OnePoint.rec <;> induction y using OnePoint.rec
  · rfl
  · exact absurd hxy.symm (hne _)
  · exact absurd hxy (hne _)
  · exact congrArg _ (hs_inj hxy)

/-- TBE-OP-1258, refuted: a box product of uncountably many non-discrete metrizable spaces is
never paracompact (local compactness is not needed). It contains a closed copy of the box product
of `ℵ₁` copies of `ω + 1`, which is not normal by Lawrence's theorem. -/
public theorem not_op1258 :
    ¬ EncyclopediaAndHandbook.UncountableBoxProductLocallyCompactMetricNormal := by
  rintro ⟨I, X, _, hI, hX, hP⟩
  have (i : I) : MetrizableSpace (X i) := (hX i).2.2
  have he (i : I) : ∃ e : OnePoint ℕ → X i, IsClosedEmbedding e :=
    exists_isClosedEmbedding_onePoint_nat (hX i).1
  choose e he using he
  have hmk : Cardinal.aleph 1 ≤ Cardinal.mk I :=
    Cardinal.aleph_one_le_iff.2 (Cardinal.aleph0_lt_mk_iff.2 hI)
  apply Lawrence.not_normalSpace_box_of_aleph_one_le hmk
  have : ∀ i, T2Space (X i) := fun i => by
    let := TopologicalSpace.metrizableSpaceMetric (X i)
    infer_instance
  let : TopologicalSpace (∀ i, X i) := BoxProduct.boxTopology X
  have : T2Space (∀ i, X i) := BoxProduct.t2Space
  have : ParacompactSpace (∀ i, X i) := hP
  exact @IsClosedEmbedding.normalSpace _ _ (BoxProduct.boxTopology fun _ : I => OnePoint ℕ) _ _ _
    (BoxProduct.isClosedEmbedding_map he)

/-- TBE-OP-2960 under `2 ^ ℵ₁ = 𝔠` (Lawrence): the `Σ`-product of `ω₁` copies of `ω + 1`, as a
subspace of the box product, is not normal. -/
public theorem op2960_of_two_pow_aleph_one_eq_continuum
    (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) :
    EncyclopediaAndHandbook.BoxSigmaProductOmegaOneNonNormalZfc :=
  Lawrence.not_normalSpace_sigma_box_omegaPlusOne h

/-- TBE-OP-3404, refuted under `2 ^ ℵ₁ = 𝔠`: the `Σ`-product of `ω₁` copies of `ω + 1` is not
paracompact, since it is Hausdorff and not normal. The hypothesis contradicts CH, so this does
not decide whether CH implies paracompactness. -/
public theorem not_op3404_of_two_pow_aleph_one_eq_continuum
    (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) :
    ¬ EncyclopediaAndHandbook.ChImpliesBoxSigmaProductOmegaOneParacompact := by
  intro hP
  apply op2960_of_two_pow_aleph_one_eq_continuum h
  let : TopologicalSpace (OmegaOne → OnePoint ℕ) :=
    BoxProduct.boxTopology fun _ : OmegaOne => OnePoint ℕ
  have : T2Space (OmegaOne → OnePoint ℕ) := BoxProduct.t2Space
  have : ParacompactSpace EncyclopediaAndHandbook.BoxSigmaOmegaOne := hP
  exact inferInstanceAs (NormalSpace EncyclopediaAndHandbook.BoxSigmaOmegaOne)

end TopologyByExample.OpenProblems.Solutions.LawrenceBoxProduct
