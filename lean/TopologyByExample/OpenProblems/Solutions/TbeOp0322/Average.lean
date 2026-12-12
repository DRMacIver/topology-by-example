/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Spectrum
public import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.MeasureTheory.Function.LpSpace.ContinuousCompMeasurePreserving
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-!
# Averaging a strongly continuous representation over a compact neighborhood

The operator obtained by integrating each vector's translates commutes with everything
commuting with the representation. Its orbit is continuous in the operator norm, because
the translations of an indicator function vary continuously in `L¹`. The construction does
not assume a countable base or σ-compactness of the group.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open MeasureTheory

section Averaging

variable {G E : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [μ.IsHaarMeasure]
    [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    (π : G →* (E →L[ℂ] E)) (hc : ∀ v, Continuous fun x => π x v)
    (hn : ∀ x v, ‖π x v‖ = ‖v‖) {K : Set G} (hK : IsCompact K)

private noncomputable def average : E →L[ℂ] E :=
  LinearMap.mkContinuous
    { toFun := fun v => ∫ x in K, π x v ∂μ
      map_add' := fun u v => by
        simp only [map_add]
        exact integral_add ((hc u).continuousOn.integrableOn_compact hK)
          ((hc v).continuousOn.integrableOn_compact hK)
      map_smul' := fun c v => by
        simp only [map_smul, RingHom.id_apply]
        exact integral_smul c (fun x => π x v) }
    (μ.real K) (fun v => by
      rw [mul_comm]
      exact norm_setIntegral_le_of_norm_le_const hK.measure_lt_top
        (fun x _ => (hn x v).le))

omit [IsTopologicalGroup G] in
private theorem commute_average (u : E →L[ℂ] E) (hu : ∀ x, π x * u = u * π x) :
    u * average μ π hc hn hK = average μ π hc hn hK * u := by
  ext v
  change u (∫ x in K, π x v ∂μ) = ∫ x in K, π x (u v) ∂μ
  rw [← u.integral_comp_comm ((hc v).continuousOn.integrableOn_compact hK)]
  exact integral_congr_ae (Eventually.of_forall fun x => congrArg (fun f : E →L[ℂ] E => f v)
    (hu x).symm)

omit [T2Space G] in
/-- Strong continuity of translation on `Lᵖ` for finite `p`. -/
theorem continuous_translate [LocallyCompactSpace G] [μ.InnerRegularCompactLTTop]
    {p : ENNReal} [Fact (1 ≤ p)]
    (hp : p ≠ ⊤) (u : Lp ℂ p μ) :
    Continuous fun a : G => Lp.compMeasurePreserving (a⁻¹ * ·)
      (measurePreserving_mul_left μ a⁻¹) u := by
  let F : G → C(G, G) := fun a => ⟨(a⁻¹ * ·), continuous_const_mul _⟩
  have hf : Continuous F := ContinuousMap.continuous_of_continuous_uncurry _
    (continuous_fst.inv.mul continuous_snd)
  exact continuous_const.compMeasurePreservingLp hf _ hp

private noncomputable def weight (a : G) : Lp ℂ 1 μ :=
  Lp.compMeasurePreserving (a⁻¹ * ·) (measurePreserving_mul_left μ a⁻¹)
    (indicatorConstLp 1 hK.measurableSet hK.measure_lt_top.ne (1 : ℂ))

omit [CompleteSpace E] in
private theorem weighted_ae (a : G) (v : E) :
    (fun x => weight μ hK a x • π x v) =ᵐ[μ]
      (K.indicator fun y => π a (π y v)) ∘ (a⁻¹ * ·) := by
  let w := indicatorConstLp 1 hK.measurableSet hK.measure_lt_top.ne (1 : ℂ) (μ := μ)
  have hw : ⇑w =ᵐ[μ] K.indicator (fun _ => (1 : ℂ)) := indicatorConstLp_coeFn
  have hm := measurePreserving_mul_left μ a⁻¹
  filter_upwards [Lp.coeFn_compMeasurePreserving w hm, hm.quasiMeasurePreserving.ae_eq_comp hw]
    with x h₁ h₂
  change weight μ hK a x = _ at h₁
  rw [h₁.trans h₂]
  by_cases h : a⁻¹ * x ∈ K
  · simp only [comp_apply, indicator_of_mem h, one_smul]
    rw [← mul_apply_eq_comp, ← map_mul, mul_inv_cancel_left]
  · simp [h]

omit [CompleteSpace E] in
include hc in
private theorem weighted_integrable (a : G) (v : E) :
    Integrable (fun x => weight μ hK a x • π x v) μ := by
  have h : IntegrableOn (fun y => π a (π y v)) K μ :=
    ((π a).continuous.comp (hc v)).continuousOn.integrableOn_compact hK
  exact ((measurePreserving_mul_left μ a⁻¹).integrable_comp_of_integrable
    (h.integrable_indicator hK.measurableSet)).congr (weighted_ae μ π hK a v).symm

private theorem average_shift (a : G) (v : E) :
    (π a * average μ π hc hn hK) v = ∫ x, weight μ hK a x • π x v ∂μ := by
  change π a (∫ x in K, π x v ∂μ) = _
  rw [← (π a).integral_comp_comm ((hc v).continuousOn.integrableOn_compact hK),
    ← integral_indicator hK.measurableSet, integral_congr_ae (weighted_ae μ π hK a v)]
  exact ((measurePreserving_mul_left μ a⁻¹).integral_comp
    (MeasurableEquiv.mulLeft a⁻¹).measurableEmbedding _).symm

private theorem average_dist (a b : G) :
    dist (π a * average μ π hc hn hK) (π b * average μ π hc hn hK) ≤
      dist (weight μ hK a) (weight μ hK b) := by
  rw [dist_eq_norm, dist_eq_norm]
  apply ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _)
  intro v
  rw [sub_apply, average_shift, average_shift,
    ← integral_sub (weighted_integrable μ π hc hK a v) (weighted_integrable μ π hc hK b v),
    L1.norm_eq_integral_norm, ← integral_mul_const]
  refine (norm_integral_le_integral_norm _).trans (integral_congr_ae ?_).le
  filter_upwards [Lp.coeFn_sub (weight μ hK a) (weight μ hK b)] with x hx
  rw [← sub_smul, norm_smul, hn, hx]
  rfl

variable [LocallyCompactSpace G] [μ.InnerRegularCompactLTTop]

private theorem continuous_average :
    Continuous fun a => π a * average μ π hc hn hK := by
  have hw : Continuous (weight μ hK) := continuous_translate μ ENNReal.one_ne_top _
  refine Metric.continuous_iff'.mpr fun b ε hε => ?_
  filter_upwards [Metric.continuous_iff'.mp hw b ε hε] with a ha
  exact (average_dist μ π hc hn hK a b).trans_lt ha

omit [μ.InnerRegularCompactLTTop] [IsTopologicalGroup G] in
include hc hn in
private theorem exists_average (v : E) (hv : v ≠ 0) :
    ∃ (K : Set G) (hK : IsCompact K), average μ π hc hn hK v ≠ 0 := by
  have hp := norm_pos_iff.mpr hv
  let U := {x : G | ‖π x v - v‖ < ‖v‖ / 2}
  have hu : IsOpen U := isOpen_lt ((hc v).sub continuous_const).norm continuous_const
  have h1 : 1 ∈ U := by
    change ‖π 1 v - v‖ < ‖v‖ / 2
    simpa using hp
  obtain ⟨K, hK, hi, hs⟩ := exists_compact_subset hu h1
  have hm : 0 < μ.real K := ENNReal.toReal_pos
    (μ.measure_pos_of_mem_nhds (mem_interior_iff_mem_nhds.mp hi)).ne' hK.measure_lt_top.ne
  refine ⟨K, hK, fun hz => ?_⟩
  have h : ‖∫ x in K, π x v - v ∂μ‖ ≤ ‖v‖ / 2 * μ.real K :=
    norm_setIntegral_le_of_norm_le_const hK.measure_lt_top (fun x hx => le_of_lt (hs hx))
  change ∫ x in K, π x v ∂μ = 0 at hz
  rw [integral_sub ((hc v).continuousOn.integrableOn_compact hK)
    (continuousOn_const.integrableOn_compact hK), hz, setIntegral_const, zero_sub, norm_neg,
    norm_smul, Real.norm_of_nonneg hm.le] at h
  nlinarith [mul_pos hp hm]

end Averaging

/-- A strongly continuous unitary representation of a locally compact abelian group that moves
one vector at `g` yields a continuous character nontrivial at `g`. -/
theorem character_of_unitary {G E : Type*} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [LocallyCompactSpace G]
    [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [μ.IsHaarMeasure]
    [μ.InnerRegularCompactLTTop] [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] (π : G →* (E →L[ℂ] E))
    (hc : ∀ v, Continuous fun x => π x v) (hn : ∀ x v, ‖π x v‖ = ‖v‖)
    (hπ : ∀ x, star (π x) = π x⁻¹) (g : G) (v : E) (hv : π g v ≠ v) :
    ∃ χ : ContinuousMonoidHom G Circle, χ g ≠ 1 := by
  obtain ⟨K, hK, h⟩ := exists_average μ π hc hn (π g v - v) (sub_ne_zero.mpr hv)
  let T := average μ π hc hn hK
  have hT := commute_average μ π hc hn hK (π g) (fun x => (Commute.all x g).map π)
  refine character_of_commutant π hπ T (commute_average μ π hc hn hK)
    (continuous_average μ π hc hn hK) g ?_
  intro he
  apply h
  rw [map_sub, ← mul_apply_eq_comp, ← hT, he, sub_self]

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
