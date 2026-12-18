/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.Theorems.TinyBundle053
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Contracting a separable metrizable space along unique arcs

A connected locally path connected metrizable space with no simple closed curve has a
unique arc between any two distinct points. Fix a basepoint and a countable dense
sequence. The weighted sum of the maxima of reciprocal distance functions along the
arcs from the basepoint is continuous and strictly increasing along each such arc.
Linear interpolation of these values parametrises a contraction.

The contraction argument is adapted from the solution of TBE-OP-5473, written by
Gemini (Google DeepMind's AI model, via Antigravity) working under the direction of
Lucas Wiman (lucaswiman). This file was generalised by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Filter unitInterval

namespace TopologyByExample.DendriteTheory

/-! ### A continuous function strictly increasing along arcs -/

section PhiHelpers

variable {X : Type*} [MetricSpace X] (q : ℕ → X)

/-- Weight function `1 / (1 + dist z (q n))`, which is bounded in `(0, 1]` and `1`-Lipschitz. -/
private def phi (n : ℕ) (z : X) : ℝ := 1 / (1 + dist z (q n))

private lemma phi_pos (n : ℕ) (z : X) : 0 < phi q n z :=
  one_div_pos.2 (add_pos_of_pos_of_nonneg zero_lt_one dist_nonneg)

private lemma phi_le_one (n : ℕ) (z : X) : phi q n z ≤ 1 := by
  rw [phi, div_le_one (add_pos_of_pos_of_nonneg zero_lt_one dist_nonneg)]
  linarith [dist_nonneg (x := z) (y := q n)]

private lemma phi_sub_le (n : ℕ) (z w : X) : phi q n z - phi q n w ≤ dist z w := by
  have ha : 0 < 1 + dist z (q n) := add_pos_of_pos_of_nonneg zero_lt_one dist_nonneg
  have hb : 0 < 1 + dist w (q n) := add_pos_of_pos_of_nonneg zero_lt_one dist_nonneg
  have htri : dist w (q n) - dist z (q n) ≤ dist z w := by
    have h := dist_triangle w z (q n)
    rw [dist_comm w z] at h
    linarith
  have h1 : (1 : ℝ) ≤ (1 + dist z (q n)) * (1 + dist w (q n)) := by
    nlinarith [dist_nonneg (x := z) (y := q n), dist_nonneg (x := w) (y := q n)]
  rw [phi, phi, div_sub_div _ _ (ne_of_gt ha) (ne_of_gt hb), one_mul, mul_one,
    div_le_iff₀ (mul_pos ha hb)]
  nlinarith [dist_nonneg (x := z) (y := w)]

/-- Supremum of `phi q n` over the unique arc `arcHull x₀ x`. -/
private def arcMax (x₀ : X) (n : ℕ) (x : X) : ℝ := sSup (phi q n '' arcHull x₀ x)

private lemma arcMax_nonneg (x₀ : X) (n : ℕ) (x : X) : 0 ≤ arcMax q x₀ n x := by
  have hbdd : BddAbove (phi q n '' arcHull x₀ x) :=
    ⟨1, by rintro _ ⟨z, _, rfl⟩; exact phi_le_one q n z⟩
  exact le_trans (phi_pos q n x₀).le
    (le_csSup hbdd ⟨x₀, left_mem_arcHull x₀ x, rfl⟩)

private lemma arcMax_le_one (x₀ : X) (n : ℕ) (x : X) : arcMax q x₀ n x ≤ 1 := by
  have hne : (phi q n '' arcHull x₀ x).Nonempty := ⟨phi q n x₀, x₀, left_mem_arcHull x₀ x, rfl⟩
  exact csSup_le hne (by rintro _ ⟨z, _, rfl⟩; exact phi_le_one q n z)

private lemma le_arcMax {x₀ : X} {n : ℕ} {x z : X} (hz : z ∈ arcHull x₀ x) :
    phi q n z ≤ arcMax q x₀ n x :=
  le_csSup ⟨1, by rintro _ ⟨w, _, rfl⟩; exact phi_le_one q n w⟩ ⟨z, hz, rfl⟩

private lemma arcMax_le_of_forall {x₀ : X} {n : ℕ} {x : X} {c : ℝ}
    (hc : ∀ z ∈ arcHull x₀ x, phi q n z ≤ c) : arcMax q x₀ n x ≤ c :=
  csSup_le ⟨phi q n x₀, x₀, left_mem_arcHull x₀ x, rfl⟩ (by rintro _ ⟨z, hz, rfl⟩; exact hc z hz)

/-- Continuous strictly arc-monotone functional `L : X → ℝ`. -/
private def arcMeasure (x₀ : X) (x : X) : ℝ := ∑' n : ℕ, (1 / 2 : ℝ) ^ n * arcMax q x₀ n x

private lemma summable_arcMeasure (x₀ : X) (x : X) :
    Summable fun n : ℕ ↦ (1 / 2 : ℝ) ^ n * arcMax q x₀ n x := by
  refine Summable.of_nonneg_of_le (fun n ↦ mul_nonneg (by positivity) (arcMax_nonneg q x₀ n x))
    (fun n ↦ ?_) summable_geometric_two
  calc (1 / 2 : ℝ) ^ n * arcMax q x₀ n x ≤ (1 / 2 : ℝ) ^ n * 1 :=
        mul_le_mul_of_nonneg_left (arcMax_le_one q x₀ n x) (by positivity)
    _ = (1 / 2 : ℝ) ^ n := mul_one _

end PhiHelpers

section ArcContraction

variable {X : Type*} [MetricSpace X] [LocallyConnectedSpace X] [LocallyPathConnectedSpace X]
  [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X) (x₀ : X) (q : ℕ → X)

omit [LocallyConnectedSpace X] in
include hX in
private lemma arcMeasure_mono {x y : X} (hy : y ∈ arcHull x₀ x) :
    arcMeasure q x₀ y ≤ arcMeasure q x₀ x := by
  apply Summable.tsum_le_tsum (fun n ↦ ?_)
    (summable_arcMeasure q x₀ y) (summable_arcMeasure q x₀ x)
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact arcMax_le_of_forall q fun z hz ↦
    le_arcMax q (arcHull_subset_arcHull hX (left_mem_arcHull x₀ x) hy hz)

omit [LocallyConnectedSpace X] [InjectivelyPathConnectedSpace X] in
include hX in
private lemma arcHull_prefix_of_injective_path {a b : X} (p : Path a b) (hp : Function.Injective p)
    (t : I) : arcHull a (p t) = p '' Icc 0 t := by
  by_cases ht : t = 0
  · subst ht
    rw [p.source, arcHull_self, Icc_self, image_singleton, p.source]
  · have hsub := injective_arcSubpath p hp 0 t (Ne.symm ht)
    have hrange : range (arcSubpath p 0 t) = arcHull a (p t) :=
      (range_eq_arcHull hX (arcSubpath p 0 t) hsub).trans (by rw [p.source])
    rw [← hrange]
    ext z
    simp only [mem_range, mem_image, mem_Icc, arcSubpath, Path.coe_mk_mk]
    constructor
    · rintro ⟨u, rfl⟩
      have hu : Path.segment (0 : ℝ) (t : ℝ) u ∈ Icc (0 : ℝ) t := by
        rw [← segment_eq_Icc t.property.1, ← Path.range_segment]
        exact mem_range_self u
      have huI : Path.segment (0 : ℝ) (t : ℝ) u ∈ I := ⟨hu.1, hu.2.trans t.property.2⟩
      refine ⟨⟨_, huI⟩, ⟨by exact_mod_cast hu.1, by exact_mod_cast hu.2⟩, ?_⟩
      exact (p.extend_apply huI).symm
    · rintro ⟨u, ⟨_, hut⟩, rfl⟩
      have htpos : (0 : ℝ) < t :=
        lt_of_le_of_ne t.property.1 (Ne.symm (Subtype.coe_ne_coe.2 ht))
      let s : I := ⟨(u : ℝ) / (t : ℝ), div_nonneg u.property.1 htpos.le,
        (div_le_one htpos).2 (by exact_mod_cast hut)⟩
      refine ⟨s, ?_⟩
      have hseg : Path.segment ((0 : I) : ℝ) (t : ℝ) s = (u : ℝ) := by
        change AffineMap.lineMap (0 : ℝ) (t : ℝ) ((u : ℝ) / (t : ℝ)) = (u : ℝ)
        rw [AffineMap.lineMap_apply_module]
        simp only [smul_eq_mul, mul_zero, isUnit_iff_ne_zero, ne_eq, ne_of_gt htpos,
            not_false_eq_true, IsUnit.div_mul_cancel, zero_add]
      rw [hseg, p.extend_extends']

omit [LocallyConnectedSpace X] in
include hX in
private lemma arcMeasure_strictMono (hq : DenseRange q) {x y : X}
    (hy : y ∈ arcHull x₀ x) (hyx : y ≠ x) : arcMeasure q x₀ y < arcMeasure q x₀ x := by
  have hx0 : x₀ ≠ x := fun h ↦ by
    subst h; rw [arcHull_self] at hy; exact hyx hy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x₀ x hx0
  have hy_range : y ∈ range p := (range_eq_arcHull hX p hp).symm ▸ hy
  obtain ⟨t, rfl⟩ := hy_range
  have ht1 : t ≠ 1 := fun h ↦ hyx (by rw [h, p.target])
  have hxnot : x ∉ arcHull x₀ (p t) := by
    rw [arcHull_prefix_of_injective_path hX p hp t]
    rintro ⟨u, ⟨_, hut⟩, hux⟩
    have hu1 : u = 1 := hp (hux.trans p.target.symm)
    subst hu1
    exact ht1 (le_antisymm t.property.2 hut)
  have hKcl : IsClosed (arcHull x₀ (p t)) := (isCompact_arcHull hX x₀ (p t)).isClosed
  have hKne : (arcHull x₀ (p t)).Nonempty := ⟨x₀, left_mem_arcHull x₀ (p t)⟩
  set δ := Metric.infDist x (arcHull x₀ (p t))
  have hδ : 0 < δ := (hKcl.notMem_iff_infDist_pos hKne).1 hxnot
  obtain ⟨n, hn⟩ := Metric.denseRange_iff.1 hq x (δ / 3) (by positivity)
  have hstrict : arcMax q x₀ n (p t) < arcMax q x₀ n x := by
    have hbd : arcMax q x₀ n (p t) ≤ 1 / (1 + 2 * δ / 3) := by
      refine arcMax_le_of_forall q fun z hz ↦ ?_
      have hxz : δ ≤ dist x z := Metric.infDist_le_dist_of_mem hz
      have hzq : 2 * δ / 3 ≤ dist z (q n) := by
        have := dist_triangle x (q n) z
        rw [dist_comm (q n) z] at this
        linarith
      exact one_div_le_one_div_of_le (by positivity) (by linarith)
    have hlt : 1 / (1 + 2 * δ / 3) < phi q n x := by
      rw [phi]
      exact one_div_lt_one_div_of_lt
        (add_pos_of_pos_of_nonneg zero_lt_one dist_nonneg) (by linarith)
    exact lt_of_le_of_lt hbd (lt_of_lt_of_le hlt (le_arcMax q (right_mem_arcHull x₀ x)))
  refine Summable.tsum_lt_tsum (i := n) (fun k ↦ ?_) ?_
    (summable_arcMeasure q x₀ (p t)) (summable_arcMeasure q x₀ x)
  · apply mul_le_mul_of_nonneg_left _ (by positivity)
    exact arcMax_le_of_forall q fun z hz ↦
      le_arcMax q (arcHull_subset_arcHull hX (left_mem_arcHull x₀ x) hy hz)
  · exact mul_lt_mul_of_pos_left hstrict (by positivity)

include hX in
private lemma continuous_arcMeasure : Continuous (arcMeasure q x₀) := by
  rw [Metric.continuous_iff]
  intro x ε hε
  set δ := ε / 5
  have hδ : 0 < δ := by positivity
  obtain ⟨V, ⟨hVo, hxV, hVc⟩, hVball⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (Metric.ball_mem_nhds x hδ)
  obtain ⟨r, hr, hrV⟩ := Metric.isOpen_iff.1 hVo x hxV
  refine ⟨r, hr, fun y hy ↦ ?_⟩
  have hyV : y ∈ V := hrV hy
  have hxy_sub : arcHull x y ⊆ Metric.ball x δ :=
    (arcHull_subset hVc.isPreconnected hxV hyV).trans hVball
  have hdist_xy : dist x y < δ := by
    have := hVball hyV
    rwa [Metric.mem_ball, dist_comm] at this
  have hdiff : ∀ n : ℕ, |arcMax q x₀ n y - arcMax q x₀ n x| ≤ 2 * δ := fun n ↦ by
    rw [abs_sub_le_iff]
    constructor
    · have hle : arcMax q x₀ n y ≤ arcMax q x₀ n x + 2 * δ := by
        refine arcMax_le_of_forall q fun z hz ↦ ?_
        rcases arcHull_triangle_subset hX x₀ x y hz with hzx | hzy
        · linarith [le_arcMax q (x₀ := x₀) (n := n) hzx]
        · have hdz : dist z x < δ := hxy_sub hzy
          linarith [phi_sub_le q n z x, le_arcMax q (x₀ := x₀) (n := n) (right_mem_arcHull x₀ x)]
      linarith
    · have hle : arcMax q x₀ n x ≤ arcMax q x₀ n y + 2 * δ := by
        refine arcMax_le_of_forall q fun z hz ↦ ?_
        rcases arcHull_triangle_subset hX x₀ y x hz with hzy | hzx
        · linarith [le_arcMax q (x₀ := x₀) (n := n) hzy]
        · rw [arcHull_comm] at hzx
          have hdz : dist z x < δ := hxy_sub hzx
          have hdzy : dist z y < 2 * δ := lt_of_le_of_lt (dist_triangle z x y) (by linarith)
          linarith [phi_sub_le q n z y, le_arcMax q (x₀ := x₀) (n := n) (right_mem_arcHull x₀ y)]
      linarith
  have htsum_eq : arcMeasure q x₀ y - arcMeasure q x₀ x =
      ∑' n : ℕ, (1 / 2 : ℝ) ^ n * (arcMax q x₀ n y - arcMax q x₀ n x) := by
    rw [arcMeasure, arcMeasure, ← (summable_arcMeasure q x₀ y).tsum_sub
      (summable_arcMeasure q x₀ x)]
    congr 1; ext n; ring
  rw [Real.dist_eq, htsum_eq]
  have habs_sum :
      Summable fun n : ℕ ↦ ‖(1 / 2 : ℝ) ^ n * (arcMax q x₀ n y - arcMax q x₀ n x)‖ := by
    refine Summable.of_nonneg_of_le (fun _ ↦ norm_nonneg _) (fun n ↦ ?_)
      (summable_geometric_two.mul_right (2 * δ))
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ n)]
    exact mul_le_mul_of_nonneg_left (hdiff n) (by positivity)
  have hle : |∑' n : ℕ, (1 / 2 : ℝ) ^ n * (arcMax q x₀ n y - arcMax q x₀ n x)| ≤
      ∑' n : ℕ, (1 / 2 : ℝ) ^ n * (2 * δ) := by
    calc |∑' n : ℕ, (1 / 2 : ℝ) ^ n * (arcMax q x₀ n y - arcMax q x₀ n x)|
        ≤ ∑' n : ℕ, ‖(1 / 2 : ℝ) ^ n * (arcMax q x₀ n y - arcMax q x₀ n x)‖ :=
          norm_tsum_le_tsum_norm habs_sum
      _ ≤ ∑' n : ℕ, (1 / 2 : ℝ) ^ n * (2 * δ) := by
          refine Summable.tsum_le_tsum (fun n ↦ ?_) habs_sum
            (summable_geometric_two.mul_right (2 * δ))
          rw [Real.norm_eq_abs, abs_mul,
            abs_of_nonneg (by positivity : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ n)]
          exact mul_le_mul_of_nonneg_left (hdiff n) (by positivity)
  rw [tsum_mul_right, tsum_geometric_two] at hle
  have h4δ : 2 * (2 * δ) < ε := by dsimp only [δ]; linarith
  linarith

/-! ### Contraction along `arcHull x₀ x` -/

include hX in
private lemma exists_unique_arcPoint (hq : DenseRange q) (t : I) (x : X) :
    ∃! z : X, z ∈ arcHull x₀ x ∧
      arcMeasure q x₀ z = (1 - (t : ℝ)) * arcMeasure q x₀ x + (t : ℝ) * arcMeasure q x₀ x₀ := by
  set target := (1 - (t : ℝ)) * arcMeasure q x₀ x + (t : ℝ) * arcMeasure q x₀ x₀
  by_cases hx : x₀ = x
  · subst hx
    refine ⟨x₀, ⟨left_mem_arcHull x₀ x₀, by ring⟩, fun z hz ↦ ?_⟩
    rw [arcHull_self] at hz
    exact hz.1
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x₀ x hx
    have hrange : range p = arcHull x₀ x := range_eq_arcHull hX p hp
    have hmono : StrictMono (arcMeasure q x₀ ∘ p) := fun a b hab ↦ by
      have ha_mem : p a ∈ arcHull x₀ (p b) := by
        rw [arcHull_prefix_of_injective_path hX p hp b]
        exact ⟨a, ⟨bot_le, hab.le⟩, rfl⟩
      exact arcMeasure_strictMono hX x₀ q hq ha_mem (hp.ne hab.ne)
    have hcont : Continuous (arcMeasure q x₀ ∘ p) :=
      (continuous_arcMeasure hX x₀ q).comp p.continuous
    have hLle : arcMeasure q x₀ x₀ ≤ arcMeasure q x₀ x :=
      arcMeasure_mono hX x₀ q (left_mem_arcHull x₀ x)
    have ht_mem : target ∈ Icc (arcMeasure q x₀ (p 0)) (arcMeasure q x₀ (p 1)) := by
      rw [p.source, p.target]
      exact ⟨by nlinarith [t.property.1, t.property.2], by nlinarith [t.property.1, t.property.2]⟩
    have hIVT := intermediate_value_Icc (zero_le_one : (0 : I) ≤ 1) hcont.continuousOn ht_mem
    obtain ⟨s, -, hs⟩ := hIVT
    refine ⟨p s, ⟨hrange ▸ mem_range_self s, hs⟩, fun z ⟨hz_mem, hz_eq⟩ ↦ ?_⟩
    obtain ⟨u, rfl⟩ := hrange ▸ hz_mem
    have hu : u = s := hmono.injective (hz_eq.trans hs.symm)
    rw [hu]

/-- Contraction map sending `(t, x)` to the unique point on `arcHull x₀ x` with interpolated
`arcMeasure`. -/
private def contractFun (hq : DenseRange q) (p : I × X) : X :=
  (exists_unique_arcPoint hX x₀ q hq p.1 p.2).choose

include hX in
private lemma contractFun_spec (hq : DenseRange q) (t : I) (x : X) :
    contractFun hX x₀ q hq (t, x) ∈ arcHull x₀ x ∧
      arcMeasure q x₀ (contractFun hX x₀ q hq (t, x)) =
        (1 - (t : ℝ)) * arcMeasure q x₀ x + (t : ℝ) * arcMeasure q x₀ x₀ :=
  (exists_unique_arcPoint hX x₀ q hq t x).choose_spec.1

include hX in
private lemma contractFun_zero (hq : DenseRange q) (x : X) :
    contractFun hX x₀ q hq (0, x) = x :=
  ((exists_unique_arcPoint hX x₀ q hq 0 x).choose_spec.2 x
    ⟨right_mem_arcHull x₀ x, by simp⟩).symm

include hX in
private lemma contractFun_one (hq : DenseRange q) (x : X) :
    contractFun hX x₀ q hq (1, x) = x₀ :=
  ((exists_unique_arcPoint hX x₀ q hq 1 x).choose_spec.2 x₀
    ⟨left_mem_arcHull x₀ x, by simp only [Icc.coe_one, sub_self, zero_mul, one_mul, zero_add]⟩).symm

include hX in
private lemma continuousAt_contractFun_base (hq : DenseRange q) (t : I) :
    ContinuousAt (contractFun hX x₀ q hq) (t, x₀) := by
  rw [ContinuousAt, tendsto_nhds]
  intro U hUo hzU
  have hz0 : contractFun hX x₀ q hq (t, x₀) = x₀ := by
    have hmem := (contractFun_spec hX x₀ q hq t x₀).1
    rwa [arcHull_self] at hmem
  rw [hz0] at hzU
  obtain ⟨V, ⟨hVo, hxV, hVc⟩, hVU⟩ :=
    (LocallyConnectedSpace.open_connected_basis x₀).mem_iff.mp (hUo.mem_nhds hzU)
  rw [nhds_prod_eq]
  refine Filter.mem_of_superset (Filter.prod_mem_prod Filter.univ_mem (hVo.mem_nhds hxV)) ?_
  rintro ⟨t', x'⟩ ⟨_, hx'V⟩
  exact hVU (arcHull_subset hVc.isPreconnected hxV hx'V (contractFun_spec hX x₀ q hq t' x').1)

include hX in
private lemma continuousAt_contractFun_ne (hq : DenseRange q) (t : I) {x : X} (hx0 : x₀ ≠ x) :
    ContinuousAt (contractFun hX x₀ q hq) (t, x) := by
  rw [ContinuousAt, tendsto_nhds]
  intro U hUo hzU
  set H := contractFun hX x₀ q hq
  set L := arcMeasure q x₀
  set z := H (t, x)
  have hz_spec := contractFun_spec hX x₀ q hq t x
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x₀ x hx0
  have hrange : range p = arcHull x₀ x := range_eq_arcHull hX p hp
  have hLmono : StrictMono (L ∘ p) := fun a b hab ↦ by
    have ha_mem : p a ∈ arcHull x₀ (p b) := by
      rw [arcHull_prefix_of_injective_path hX p hp b]
      exact ⟨a, ⟨bot_le, hab.le⟩, rfl⟩
    exact arcMeasure_strictMono hX x₀ q hq ha_mem (hp.ne hab.ne)
  obtain ⟨s, hs⟩ : z ∈ range p := hrange.symm ▸ hz_spec.1
  let target : I × X → ℝ := fun w ↦ (1 - (w.1 : ℝ)) * L w.2 + (w.1 : ℝ) * L x₀
  have htarget_cont : Continuous target :=
    ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
      ((continuous_arcMeasure hX x₀ q).comp continuous_snd)).add
      ((continuous_subtypeVal.comp continuous_fst).mul continuous_const)
  have htarget_tx : target (t, x) = L (p s) := by
    rw [hs]; exact hz_spec.2.symm
  obtain ⟨V, ⟨hVo, hzV, hVc⟩, hVU⟩ :=
    (LocallyConnectedSpace.open_connected_basis z).mem_iff.mp (hUo.mem_nhds hzU)
  by_cases hs1 : s = 1
  · have hzx : z = x := hs.symm.trans (by rw [hs1, p.target])
    have hxV : x ∈ V := hzx ▸ hzV
    have hpre_nhds : p ⁻¹' V ∈ 𝓝 (1 : I) :=
      p.continuous.continuousAt (by rw [p.target]; exact hVo.mem_nhds hxV)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hpre_nhds
    let a : I := ⟨max 0 (1 - ε / 2), le_max_left _ _, max_le zero_le_one (by linarith)⟩
    have ha1 : a < 1 := by
      change (a : ℝ) < 1
      simp only [a, max_lt_iff]
      exact ⟨zero_lt_one, by linarith⟩
    have hp_sub : p '' Icc a 1 ⊆ V := by
      rintro _ ⟨u, ⟨hau, _⟩, rfl⟩
      apply hball
      have h1 : ((1 : I) : ℝ) = 1 := rfl
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, h1]
      have ha_ge : 1 - ε / 2 ≤ (a : ℝ) := le_max_right _ _
      have hu_ge : (a : ℝ) ≤ u := hau
      have hu_le : (u : ℝ) ≤ 1 := u.property.2
      rw [abs_lt]
      constructor <;> linarith
    have hLa : L (p a) < target (t, x) := by
      rw [htarget_tx, hs1]; exact hLmono ha1
    have hTmem : target ⁻¹' Ioi (L (p a)) ∈ 𝓝 (t, x) :=
      htarget_cont.continuousAt (isOpen_Ioi.mem_nhds hLa)
    have hVmem : Prod.snd ⁻¹' V ∈ 𝓝 (t, x) :=
      continuous_snd.continuousAt (hVo.mem_nhds hxV)
    refine Filter.mem_of_superset (Filter.inter_mem hTmem hVmem) ?_
    rintro ⟨t', x'⟩ ⟨hgt, hx'V⟩
    set z' := H (t', x')
    have hz'_spec := contractFun_spec hX x₀ q hq t' x'
    have hz'L : L z' = target (t', x') := hz'_spec.2
    have htri : z' ∈ arcHull x₀ x ∪ arcHull x x' :=
      arcHull_triangle_subset hX x₀ x x' hz'_spec.1
    rcases htri with hz'p | hz'V
    · obtain ⟨u, hu⟩ : z' ∈ range p := hrange.symm ▸ hz'p
      have hLu : L (p a) < L (p u) := by
        rw [hu, hz'L]; exact hgt
      have hau : a ≤ u := (hLmono.lt_iff_lt.1 hLu).le
      exact hVU (hp_sub ⟨u, ⟨hau, u.property.2⟩, hu⟩)
    · exact hVU (arcHull_subset hVc.isPreconnected hxV hx'V hz'V)
  · have hs_lt : s < 1 := lt_of_le_of_ne s.property.2 hs1
    have hpre_nhds : p ⁻¹' V ∈ 𝓝 s := p.continuous.continuousAt (by rw [hs]; exact hVo.mem_nhds hzV)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hpre_nhds
    let δ := min (ε / 2) ((1 - (s : ℝ)) / 2)
    have hδ : 0 < δ := lt_min (by positivity) (by
      have : (s : ℝ) < 1 := hs_lt
      linarith)
    let a : I :=
      ⟨max 0 ((s : ℝ) - δ), le_max_left _ _, max_le zero_le_one (by linarith [s.property.2])⟩
    let b : I := ⟨(s : ℝ) + δ, by linarith [s.property.1], by
      have : δ ≤ (1 - (s : ℝ)) / 2 := min_le_right _ _
      have : (s : ℝ) < 1 := hs_lt
      linarith⟩
    have hsb : s < b := by
      change (s : ℝ) < (s : ℝ) + δ; linarith
    have hb1 : b < 1 := by
      change (s : ℝ) + δ < 1
      have : δ ≤ (1 - (s : ℝ)) / 2 := min_le_right _ _
      have : (s : ℝ) < 1 := hs_lt
      linarith
    have hp_sub : p '' Icc a b ⊆ V := by
      rintro _ ⟨u, ⟨hau, hub⟩, rfl⟩
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      have hδe : δ ≤ ε / 2 := min_le_left _ _
      have ha_ge : (s : ℝ) - δ ≤ (a : ℝ) := le_max_right _ _
      have hu_ge : (a : ℝ) ≤ u := hau
      have hu_le : (u : ℝ) ≤ (s : ℝ) + δ := hub
      rw [abs_lt]
      constructor <;> linarith
    set K := arcHull x₀ (p b)
    have hKeq : K = p '' Icc 0 b := arcHull_prefix_of_injective_path hX p hp b
    have hxK : x ∉ K := by
      rw [hKeq]
      rintro ⟨u, ⟨_, hub⟩, hux⟩
      have hu1 : u = 1 := hp (hux.trans p.target.symm)
      subst hu1
      exact not_lt_of_ge hub hb1
    have hKcl : IsClosed K := (isCompact_arcHull hX x₀ (p b)).isClosed
    obtain ⟨W, ⟨hWo, hxW, hWc⟩, hWK⟩ :=
      (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp
        (hKcl.isOpen_compl.mem_nhds hxK)
    have hLb : target (t, x) < L (p b) := by
      rw [htarget_tx]; exact hLmono hsb
    have hT_upper : target ⁻¹' Iio (L (p b)) ∈ 𝓝 (t, x) :=
      htarget_cont.continuousAt (isOpen_Iio.mem_nhds hLb)
    have hWmem : Prod.snd ⁻¹' W ∈ 𝓝 (t, x) :=
      continuous_snd.continuousAt (hWo.mem_nhds hxW)
    have hT_lower : ∀ᶠ w : I × X in 𝓝 (t, x), s = 0 ∨ L (p a) < target w := by
      by_cases hs0 : s = 0
      · exact Filter.Eventually.of_forall fun _ ↦ Or.inl hs0
      · have hs_pos : (0 : ℝ) < s :=
          lt_of_le_of_ne s.property.1 (Ne.symm (Subtype.coe_ne_coe.2 hs0))
        have has : a < s := by
          change max 0 ((s : ℝ) - δ) < (s : ℝ)
          exact max_lt hs_pos (by linarith)
        have hLa : L (p a) < target (t, x) := by
          rw [htarget_tx]; exact hLmono has
        exact Filter.mem_of_superset (htarget_cont.continuousAt (isOpen_Ioi.mem_nhds hLa))
          fun _ h ↦ Or.inr h
    refine Filter.mem_of_superset
      (Filter.inter_mem (Filter.inter_mem hT_upper hWmem) hT_lower) ?_
    rintro ⟨t', x'⟩ ⟨⟨hlt, hx'W⟩, hlow⟩
    set z' := H (t', x')
    have hz'_spec := contractFun_spec hX x₀ q hq t' x'
    have hz'L : L z' = target (t', x') := hz'_spec.2
    have hK_sub : K ⊆ arcHull x₀ x' := by
      intro w hw
      have hw_arc : w ∈ arcHull x₀ x := by
        rw [hKeq] at hw
        obtain ⟨u, -, rfl⟩ := hw
        exact hrange ▸ mem_range_self u
      rcases arcHull_triangle_subset hX x₀ x' x hw_arc with hwx' | hwx'x
      · exact hwx'
      · rw [arcHull_comm] at hwx'x
        have hwW : w ∈ W := arcHull_subset hWc.isPreconnected hxW hx'W hwx'x
        exact (hWK hwW hw).elim
    have hx'0 : x₀ ≠ x' := fun h ↦ hWK hx'W (h ▸ left_mem_arcHull x₀ (p b))
    obtain ⟨r, hr⟩ := InjectivelyPathConnectedSpace.exists_injective_path x₀ x' hx'0
    have hrrange : range r = arcHull x₀ x' := range_eq_arcHull hX r hr
    obtain ⟨u₀, hu₀⟩ : p b ∈ range r := hrrange.symm ▸ hK_sub (right_mem_arcHull x₀ (p b))
    obtain ⟨u, hu⟩ : z' ∈ range r := hrrange.symm ▸ hz'_spec.1
    have hu_lt : u < u₀ := by
      by_contra hge
      push Not at hge
      have hpb_mem : p b ∈ arcHull x₀ z' := by
        rw [← hu, arcHull_prefix_of_injective_path hX r hr u]
        exact ⟨u₀, ⟨bot_le, hge⟩, hu₀⟩
      have hle : L (p b) ≤ L z' := arcMeasure_mono hX x₀ q hpb_mem
      rw [hz'L] at hle
      exact not_lt_of_ge hle hlt
    have hz'K : z' ∈ K := by
      rw [show K = arcHull x₀ (r u₀) by rw [hu₀], arcHull_prefix_of_injective_path hX r hr u₀]
      exact ⟨u, ⟨bot_le, hu_lt.le⟩, hu⟩
    rw [hKeq] at hz'K
    obtain ⟨v, ⟨_, hvb⟩, hv⟩ := hz'K
    rcases hlow with rfl | hgt
    · have ha0 : a = 0 := Subtype.ext (by
        change max (0 : ℝ) (0 - δ) = 0
        exact max_eq_left (by linarith))
      rw [ha0] at hp_sub
      exact hVU (hp_sub ⟨v, ⟨bot_le, hvb⟩, hv⟩)
    · have hLv : L (p a) < L (p v) := by
        rw [hv, hz'L]; exact hgt
      have hav : a ≤ v := (hLmono.lt_iff_lt.1 hLv).le
      exact hVU (hp_sub ⟨v, ⟨hav, hvb⟩, hv⟩)

include hX in
private lemma continuous_contractFun (hq : DenseRange q) :
    Continuous (contractFun hX x₀ q hq) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨t, x⟩
  by_cases hx0 : x₀ = x
  · subst hx0; exact continuousAt_contractFun_base hX x₀ q hq t
  · exact continuousAt_contractFun_ne hX x₀ q hq t hx0

end ArcContraction

end TopologyByExample.DendriteTheory

namespace TopologyByExample

open DendriteTheory

/-- A connected locally path connected separable metrizable space containing no
simple closed curve is contractible. -/
theorem NoSimpleClosedCurve.contractibleSpace {X : Type*} [TopologicalSpace X]
    [MetrizableSpace X] [SeparableSpace X] [ConnectedSpace X] [LocallyPathConnectedSpace X]
    (hX : NoSimpleClosedCurve X) : ContractibleSpace X := by
  let := metrizableSpaceMetric X
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  have : InjectivelyPathConnectedSpace X := by
    refine ⟨fun a b hab ↦ ?_⟩
    obtain ⟨p⟩ := PathConnectedSpace.joined a b
    obtain ⟨r, hr, _⟩ := PathLoopErasure.path_contains_injective p hab
    exact ⟨r, hr⟩
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  obtain ⟨q, hq⟩ := exists_dense_seq X
  rw [contractible_iff_id_nullhomotopic]
  exact ⟨x₀, ⟨⟨⟨contractFun hX x₀ q hq, continuous_contractFun hX x₀ q hq⟩,
    contractFun_zero hX x₀ q hq, contractFun_one hX x₀ q hq⟩⟩⟩

end TopologyByExample
