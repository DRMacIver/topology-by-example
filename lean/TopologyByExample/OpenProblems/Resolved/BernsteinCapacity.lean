/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.Theorems.SparseTwin022
import Mathlib.Analysis.SpecialFunctions.Pow.Integral
import Mathlib.MeasureTheory.MeasurableSpace.Card
import Mathlib.MeasureTheory.Group.LIntegral

/-!
# A Bernstein set of positive outer Newtonian capacity

Every Borel subset of the Bernstein set is countable, hence of zero
outer capacity by a cover with small balls. In contrast any open set
containing it has countable complement. Restricting volume to the unit
ball and normalizing its energy gives a uniform positive lower bound on
the inner capacity of all these open sets.

The Bernstein recursion uses choice. This answers the universal
assertion in ZFC and leaves the consistency problem in ZF with
dependent choice aside.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Metric MeasureTheory
open scoped ENNReal NNReal

namespace TopologyByExample.OpenProblems.Resolved.BernsteinCapacity

open PorterWoodsMonkSetTheory

private abbrev E := Fin 3 → ℝ

open Cardinal BernsteinRecursion in
private theorem split :
    ∃ A : Set E, (∀ B ⊆ A, MeasurableSet B → B.Countable) ∧
      ∀ U, IsOpen U → A ⊆ U → Uᶜ.Countable := by
  classical
  let S := {B : Set E | MeasurableSet B ∧ ¬ B.Countable}
  have hs : #S ≤ 𝔠 := by
    apply (mk_le_mk_of_subset (show S ⊆ {B | MeasurableSet B} from fun _ h ↦ h.1)).trans
    obtain ⟨g, hg, he⟩ := MeasurableSpace.CountablyGenerated.isCountablyGenerated (α := E)
    rw [he]
    exact MeasurableSpace.cardinal_measurableSet_le_continuum
      (hg.le_aleph0.trans aleph0_lt_continuum.le)
  have he (B : S) : #B.val = 𝔠 := by
    apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
    obtain ⟨f, hf, _, hi⟩ := IdealForcing.contains_cantor B.property.1 B.property.2
    let g (x : ℕ → Bool) : B.val := ⟨f x, hf (mem_range_self x)⟩
    have hcard := mk_le_of_injective (show Function.Injective g from
      fun _ _ h ↦ hi (congrArg Subtype.val h))
    simpa [mk_arrow, mk_bool, two_power_aleph0] using hcard
  have : Uncountable E :=
    Function.Injective.uncountable (f := fun x : ℝ ↦ fun _ : Fin 3 ↦ x)
      fun _ _ h ↦ congrFun h 0
  have : Nonempty S := ⟨⟨univ, MeasurableSet.univ, not_countable_univ⟩⟩
  obtain ⟨j⟩ := hs.trans_eq cardinal_index.symm
  let e := Function.invFun j
  have hsurj : Function.Surjective e := Function.invFun_surjective j.injective
  let C (i : Index) := (e i).val
  let p := pairs C (fun i ↦ he (e i))
  let A := range fun i ↦ (p i).1
  refine ⟨A, ?_, ?_⟩
  · intro B hb hm
    by_contra h
    obtain ⟨i, hi⟩ := hsurj ⟨B, hm, h⟩
    have hx : (p i).2 ∈ C i := (pairs_spec C _ i).2.1
    have heq : C i = B := congrArg Subtype.val hi
    rw [heq] at hx
    exact disjoint_left.mp (disjoint_ranges C _) (hb hx) (mem_range_self i)
  intro U hu hsub
  by_contra h
  obtain ⟨i, hi⟩ := hsurj ⟨Uᶜ, hu.measurableSet.compl, h⟩
  have hx : (p i).1 ∈ C i := (pairs_spec C _ i).1
  have heq : C i = Uᶜ := congrArg Subtype.val hi
  rw [heq] at hx
  exact hx (hsub (mem_range_self i))

private noncomputable def energy (μ : Measure E) :=
  ∫⁻ x, ∫⁻ y, (edist x y)⁻¹ ∂μ ∂μ

private theorem ball_bound {μ : Measure E} (h : energy μ ≤ 1)
    (a : E) {r : ℝ≥0} (hr : 0 < r) :
    μ (ball a ((r : ℝ) ^ 2 / 2)) ≤ (r : ℝ≥0∞) := by
  let B := ball a ((r : ℝ) ^ 2 / 2)
  let q : ℝ≥0∞ := (r : ℝ≥0∞) ^ 2
  have hq : q ≠ 0 := pow_ne_zero _ (ENNReal.coe_ne_zero.mpr hr.ne')
  have hq' : q ≠ ∞ := ENNReal.pow_ne_top (by simp)
  have hdist (x : E) (hx : x ∈ B) (y : E) (hy : y ∈ B) : edist x y ≤ q := by
    rw [edist_dist]
    have hle : dist x y ≤ (r : ℝ) ^ 2 := by
      have h₁ := mem_ball.mp hx
      have h₂ := mem_ball.mp hy
      linarith [dist_triangle_right x y a]
    exact (ENNReal.ofReal_le_ofReal hle).trans_eq
      (by rw [ENNReal.ofReal_pow (by positivity), ENNReal.ofReal_coe_nnreal])
  have hbound : q⁻¹ * μ B * μ B ≤ 1 := by
    refine le_trans ?_ h
    rw [← setLIntegral_const]
    apply le_trans _ (setLIntegral_le_lintegral B _)
    refine setLIntegral_mono' measurableSet_ball fun x hx ↦ ?_
    rw [← setLIntegral_const]
    apply le_trans _ (setLIntegral_le_lintegral B _)
    exact setLIntegral_mono' measurableSet_ball
      fun y hy ↦ ENNReal.inv_le_inv.mpr (hdist x hx y hy)
  rw [mul_assoc, ← sq, ENNReal.inv_mul_le_iff hq hq', mul_one] at hbound
  rcases le_total (μ B) (r : ℝ≥0∞) with h | h
  · exact h
  apply (ENNReal.mul_le_mul_iff_right (ENNReal.coe_ne_zero.mpr hr.ne') ENNReal.coe_ne_top).mp
  unfold q at hbound
  simp only [sq] at hbound
  exact (mul_le_mul' h le_rfl).trans hbound

private theorem null {A : Set E} (ha : A.Countable) : newtonianOuterCapacity A = 0 := by
  have := ha.to_subtype
  by_contra h
  obtain ⟨r, hr, hsum⟩ := ENNReal.exists_pos_sum_of_countable h A
  let V (a : A) := ball a.val ((r a : ℝ) ^ 2 / 2)
  have hsub : A ⊆ ⋃ a, V a := by
    intro x hx
    refine mem_iUnion.mpr ⟨⟨x, hx⟩, mem_ball_self ?_⟩
    have hpos := hr ⟨x, hx⟩
    positivity
  have hop : IsOpen (⋃ a, V a) := isOpen_iUnion (fun _ ↦ isOpen_ball)
  apply hsum.not_ge
  unfold newtonianOuterCapacity
  refine iInf_le_of_le (⋃ a, V a) (iInf_le_of_le hop (iInf_le_of_le hsub ?_))
  unfold newtonianInnerCapacity newtonianCompactCapacity
  refine iSup_le fun K ↦ iSup_le fun _ ↦ iSup_le fun hs ↦ iSup_le fun μ ↦
    iSup_le fun hμ ↦ iSup_le fun he ↦ ?_
  have hl : μ univ ≤ μ K := by
    calc
      μ univ = μ (K ∪ Kᶜ) := by rw [union_compl_self]
      _ ≤ μ K + μ Kᶜ := measure_union_le _ _
      _ = μ K := by rw [hμ, add_zero]
  exact hl.trans ((measure_mono hs).trans ((measure_iUnion_le V).trans
    (tsum_le_tsum fun a ↦ ball_bound he _ (hr a))))

private theorem singularity :
    (∫⁻ x in ball (0 : E) 2, (ENNReal.ofReal ‖x‖)⁻¹) < ∞ := by
  let f (x : E) := ‖x‖⁻¹
  have h : IntegrableOn f (ball 0 2) volume := by
    refine integrableOn_ball_of_norm_le_rpow (α := 1) (C := 1) ?_ ?_ ?_ ?_
    · simp [E]
    · simp [E]
    · filter_upwards with x
      simp [f, Real.rpow_neg_one]
    exact (measurable_norm.inv).aestronglyMeasurable
  have he : (∫⁻ x in ball (0 : E) 2, (ENNReal.ofReal ‖x‖)⁻¹) =
      ∫⁻ x in ball (0 : E) 2, ENNReal.ofReal ‖f x‖ := by
    apply lintegral_congr_ae
    filter_upwards [Measure.ae_ne _ 0] with x hx
    simp [f,
      ENNReal.ofReal_inv_of_pos (norm_pos_iff.mpr hx)]
  rw [he]
  exact (hasFiniteIntegral_iff_norm f).mp h.hasFiniteIntegral

private theorem finite_energy : energy (volume.restrict (ball (0 : E) 1)) < ∞ := by
  let B := ball (0 : E) 1
  let W := ball (0 : E) 2
  let g (x : E) := (ENNReal.ofReal ‖x‖)⁻¹
  let c := ∫⁻ x in W, g x
  apply lt_of_le_of_lt _ (ENNReal.mul_lt_top (show c < ∞ from singularity)
    (show volume B < ∞ from measure_ball_lt_top))
  rw [← setLIntegral_const]
  refine setLIntegral_mono' measurableSet_ball fun x hx ↦ ?_
  unfold c
  conv_rhs => rw [← lintegral_indicator measurableSet_ball, ← lintegral_sub_left_eq_self _ x]
  apply le_trans _ (setLIntegral_le_lintegral B (fun y ↦ W.indicator g (x - y)))
  refine setLIntegral_mono' (show MeasurableSet B from measurableSet_ball) fun y hy ↦ ?_
  have hd : x - y ∈ W := by
    rw [show W = ball 0 2 from rfl, mem_ball, dist_zero_right, ← dist_eq_norm]
    refine (dist_triangle_right x y 0).trans_lt ?_
    exact (add_lt_add (mem_ball.mp hx) (mem_ball.mp hy)).trans_eq (by norm_num)
  rw [indicator_of_mem hd, edist_dist, dist_eq_norm]

private theorem scale :
    ∃ c : ℝ≥0∞, 0 < c ∧ ∀ K ⊆ ball (0 : E) 1,
      energy (c • volume.restrict K) ≤ 1 := by
  let B := ball (0 : E) 1
  let ν := volume.restrict B
  let c := (energy ν + 1)⁻¹
  have hc : c ≤ 1 := ENNReal.inv_le_one.mpr le_add_self
  refine ⟨c, ENNReal.inv_pos.mpr (ENNReal.add_ne_top.mpr ⟨finite_energy.ne, ENNReal.one_ne_top⟩),
    ?_⟩
  intro K hk
  have hle : volume.restrict K ≤ ν := Measure.restrict_mono_set _ hk
  have hμ : c • volume.restrict K ≤ ν := by
    apply le_trans _ hle
    intro A
    rw [smul_apply, smul_eq_mul]
    exact (mul_le_mul' hc le_rfl).trans_eq (one_mul _)
  have he : c * energy ν ≤ 1 := by
    rw [mul_comm]
    exact (mul_le_mul' (le_self_add : energy ν ≤ energy ν + 1) le_rfl).trans
      (ENNReal.mul_inv_le_one _)
  refine le_trans ?_ he
  unfold energy
  rw [lintegral_smul_measure, smul_eq_mul]
  apply mul_le_mul' le_rfl
  exact lintegral_mono' hle fun _ ↦ lintegral_mono' hμ le_rfl

private theorem positive {A : Set E} (ha : ∀ U, IsOpen U → A ⊆ U → Uᶜ.Countable) :
    0 < newtonianOuterCapacity A := by
  obtain ⟨c, hc, he⟩ := scale
  let B := ball (0 : E) 1
  obtain ⟨r, hr, hr'⟩ := exists_between (show 0 < volume B from measure_ball_pos _ _ zero_lt_one)
  refine (ENNReal.mul_pos hc.ne' hr.ne').trans_le ?_
  unfold newtonianOuterCapacity
  refine le_iInf fun U ↦ le_iInf fun hu ↦ le_iInf fun hsub ↦ ?_
  have hvol : volume B ≤ volume (B ∩ U) := by
    calc
      volume B ≤ volume ((B ∩ U) ∪ Uᶜ) := measure_mono (by
        intro x hx
        by_cases h : x ∈ U
        · exact Or.inl ⟨hx, h⟩
        exact Or.inr h)
      _ ≤ volume (B ∩ U) + volume Uᶜ := measure_union_le _ _
      _ = volume (B ∩ U) := by rw [(ha U hu hsub).measure_zero volume, add_zero]
  obtain ⟨K, hK, hk, hvol'⟩ := (isOpen_ball.inter hu).exists_lt_isCompact (hr'.trans_le hvol)
  unfold newtonianInnerCapacity newtonianCompactCapacity
  refine le_iSup_of_le K (le_iSup_of_le hk (le_iSup_of_le (hK.trans inter_subset_right) ?_))
  let μ := c • volume.restrict K
  have hz : μ Kᶜ = 0 := by
    simp [μ, Measure.restrict_apply hk.measurableSet.compl]
  refine le_iSup_of_le μ (le_iSup_of_le hz
    (le_iSup_of_le (he K (hK.trans inter_subset_left)) ?_))
  simpa [μ, smul_apply] using (mul_le_mul' (le_refl c) hvol'.le)

/-- TBE-OP-1761. Choice gives a counterexample to the universal assertion. -/
public theorem disproved :
    ¬ NewtonianCapacityBorelInnerRegularityEquiconsistentWithZFC := by
  obtain ⟨A, ha, hu⟩ := split
  intro h
  obtain ⟨B, hb, hs, he⟩ := h A
  exact (positive hu).ne' (he.symm.trans (null (ha B hs (IdealForcing.borel_iff.mp hb))))

end TopologyByExample.OpenProblems.Resolved.BernsteinCapacity
