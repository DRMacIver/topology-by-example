/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoArc
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.UnitInterval

/-!
# Small-fiber maps from the constructed continuum to the interval

Clamp the first coordinate of an inverse stage chart to the unit interval.
Each fiber lies in one stage link, including the endpoint fibers, and the
two retained endpoints ensure surjectivity. This proves arc-likeness directly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set
open TopologyByExample.PseudoArcChains

namespace TopologyByExample.PseudoArcConstruction

/-- Equal clamped coordinates either agree or lie on the same outer side of the interval. -/
theorem equal_clamp_cases {u v : ℝ}
    (h : projIcc 0 1 (by norm_num) u = projIcc 0 1 (by norm_num) v) :
    (u ≤ 0 ∧ v ≤ 0) ∨ u = v ∨ (1 ≤ u ∧ 1 ≤ v) := by
  by_cases hu₀ : u ≤ 0
  · left
    exact ⟨hu₀, (projIcc_eq_left (by norm_num : (0 : ℝ) < 1)).mp
      (h.symm.trans (projIcc_of_le_left _ hu₀))⟩
  by_cases hu₁ : 1 ≤ u
  · right; right
    exact ⟨hu₁, (projIcc_eq_right (by norm_num : (0 : ℝ) < 1)).mp
      (h.symm.trans (projIcc_of_right_le _ hu₁))⟩
  have hv₀ : ¬v ≤ 0 := by
    intro hv
    exact hu₀ ((projIcc_eq_left (by norm_num : (0 : ℝ) < 1)).mp
      (h.trans (projIcc_of_le_left _ hv)))
  have hv₁ : ¬1 ≤ v := by
    intro hv
    exact hu₁ ((projIcc_eq_right (by norm_num : (0 : ℝ) < 1)).mp
      (h.trans (projIcc_of_right_le _ hv)))
  right; left
  rw [projIcc_of_mem _ ⟨by linarith, by linarith⟩,
    projIcc_of_mem _ ⟨by linarith, by linarith⟩] at h
  exact congrArg Subtype.val h

/-- Equal clamped first coordinates in a straight chain belong to a common link. -/
theorem rectangleChain_common_link (N : ℕ) (hN : 0 < N) {η : ℝ} (hη : 0 < η)
    {u v : ℝ × ℝ}
    (hu : u ∈ (rectangleChain N (1 / (N : ℝ)) η (by positivity) hη).support)
    (hv : v ∈ (rectangleChain N (1 / (N : ℝ)) η (by positivity) hη).support)
    (he : projIcc 0 1 (by norm_num) u.1 = projIcc 0 1 (by norm_num) v.1) :
    ∃ i : Fin (N + 1), u ∈ rectangleLink (1 / (N : ℝ)) η i.val ∧
      v ∈ rectangleLink (1 / (N : ℝ)) η i.val := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  let δ := 1 / (N : ℝ)
  have hδ : 0 < δ := by dsimp [δ]; positivity
  have hδN : δ * N = 1 := by dsimp [δ]; field_simp
  obtain ⟨i, hui⟩ := mem_iUnion.mp hu
  obtain ⟨j, hvj⟩ := mem_iUnion.mp hv
  change u ∈ rectangleLink δ η i.val at hui
  change v ∈ rectangleLink δ η j.val at hvj
  have left_index (k : Fin (N + 1)) {z : ℝ × ℝ}
      (hz : z ∈ rectangleLink δ η k.val) (hz₀ : z.1 ≤ 0) : k.val = 0 := by
    by_contra hk
    have hk₁ : (1 : ℝ) ≤ k.val := by exact_mod_cast (show 1 ≤ k.val by omega)
    have hmul := mul_le_mul_of_nonneg_left hk₁ hδ.le
    have hlow := hz.1.1
    nlinarith
  have right_index (k : Fin (N + 1)) {z : ℝ × ℝ}
      (hz : z ∈ rectangleLink δ η k.val) (hz₁ : 1 ≤ z.1) : k.val = N := by
    by_contra hk
    have hkN : (k.val : ℝ) + 1 ≤ N := by
      have hkbound := k.isLt
      exact_mod_cast (show k.val + 1 ≤ N by omega)
    have hmul := mul_le_mul_of_nonneg_left hkN hδ.le
    have hupp := hz.1.2
    nlinarith
  rcases equal_clamp_cases he with ⟨hu₀, hv₀⟩ | huv | ⟨hu₁, hv₁⟩
  · have hi := left_index i hui hu₀
    have hj := left_index j hvj hv₀
    refine ⟨⟨0, Nat.succ_pos N⟩, ?_, ?_⟩
    · simpa only [hi] using hui
    · simpa only [hj] using hvj
  · refine ⟨i, hui, ?_⟩
    exact ⟨huv ▸ hui.1, hvj.2⟩
  · have hi := right_index i hui hu₁
    have hj := right_index j hvj hv₁
    refine ⟨⟨N, Nat.lt_succ_self N⟩, ?_, ?_⟩
    · simpa only [hi] using hui
    · simpa only [hj] using hvj

/-- The interval coordinate read from a stage chart, clamped at the endpoints. -/
def ChartChain.intervalMap (S : ChartChain) : C(Space, unitInterval) where
  toFun x := projIcc 0 1 (by norm_num) (S.chart.symm x.val).1
  continuous_toFun := (LipschitzWith.projIcc (by norm_num : (0 : ℝ) ≤ 1)).continuous.comp
    (continuous_fst.comp (S.chart.symm.continuous.comp continuous_subtypeVal))

/-- The clamped coordinate has value zero at the retained left endpoint. -/
theorem ChartChain.intervalMap_zero (S : ChartChain) :
    S.intervalMap ⟨(0, 0), zero_mem_carrier⟩ = 0 := by
  have h := S.chart_zero
  have hs : S.chart.symm (0, 0) = (0, 0) := by
    simpa only [h] using S.chart.symm_apply_apply (0, 0)
  simp [intervalMap, hs, projIcc]

/-- The clamped coordinate has value one at the retained right endpoint. -/
theorem ChartChain.intervalMap_one (S : ChartChain) :
    S.intervalMap ⟨(1, 0), one_mem_carrier⟩ = 1 := by
  have h := S.chart_one
  have hs : S.chart.symm (1, 0) = (1, 0) := by
    simpa only [h] using S.chart.symm_apply_apply (1, 0)
  simp [intervalMap, hs, projIcc]

/-- Connectedness and the two endpoint values make each interval coordinate onto. -/
theorem ChartChain.surjective_intervalMap (S : ChartChain) :
    Function.Surjective S.intervalMap := by
  let f : Space → ℝ := fun x ↦ (S.intervalMap x : ℝ)
  have hf : Continuous f := continuous_subtypeVal.comp S.intervalMap.continuous
  have hconn := isPreconnected_range hf
  have h₀ : (0 : ℝ) ∈ range f :=
    ⟨⟨(0, 0), zero_mem_carrier⟩, by simp [f, S.intervalMap_zero]⟩
  have h₁ : (1 : ℝ) ∈ range f :=
    ⟨⟨(1, 0), one_mem_carrier⟩, by simp [f, S.intervalMap_one]⟩
  intro t
  obtain ⟨x, hx⟩ := hconn.Icc_subset h₀ h₁ t.property
  exact ⟨x, Subtype.ext hx⟩

/-- Fibers of a stage coordinate lie within single stage links. -/
theorem ChartChain.intervalMap_fiber_link (S : ChartChain)
    (hcover : carrier ⊆ S.chain.support) {x y : Space}
    (he : S.intervalMap x = S.intervalMap y) :
    ∃ i, x.val ∈ S.chain.link i ∧ y.val ∈ S.chain.link i := by
  have hx := hcover x.property
  have hy := hcover y.property
  rw [ChartChain.chain, OpenChain.support_map] at hx hy
  obtain ⟨u, hu, hux⟩ := hx
  obtain ⟨v, hv, hvy⟩ := hy
  have he' : projIcc 0 1 (by norm_num) u.1 = projIcc 0 1 (by norm_num) v.1 := by
    change projIcc 0 1 (by norm_num) (S.chart.symm x.val).1 =
      projIcc 0 1 (by norm_num) (S.chart.symm y.val).1 at he
    simpa only [← hux, ← hvy, Homeomorph.symm_apply_apply] using he
  obtain ⟨i, hui, hvi⟩ :=
    rectangleChain_common_link S.intervals S.intervals_pos S.height_pos hu hv he'
  exact ⟨i, ⟨u, hui, hux⟩, ⟨v, hvi, hvy⟩⟩

/-- The constructed continuum admits onto interval maps with arbitrarily small fibers. -/
theorem arc_like (ε : ℝ) (hε : 0 < ε) :
    ∃ f : C(Space, unitInterval), Function.Surjective f ∧
      ∀ x y, f x = f y → dist x y < ε := by
  obtain ⟨n, hn⟩ := exists_metricCrooked hε
  refine ⟨(stage n).intervalMap, (stage n).surjective_intervalMap, ?_⟩
  intro x y he
  obtain ⟨i, hxi, hyi⟩ := (stage n).intervalMap_fiber_link (iInter_subset _ n) he
  exact hn.hasMesh i x.val hxi y.val hyi

/-- The same maps satisfy the strict fiber-diameter definition of arc-likeness. -/
theorem arc_like_diameter (ε : ℝ) (hε : 0 < ε) :
    ∃ f : C(Space, unitInterval), Function.Surjective f ∧
      ∀ t, Metric.diam (f ⁻¹' {t}) < ε := by
  obtain ⟨f, hf, hfiber⟩ := arc_like (ε / 2) (half_pos hε)
  refine ⟨f, hf, fun t ↦ lt_of_le_of_lt ?_ (half_lt_self hε)⟩
  apply Metric.diam_le_of_forall_dist_le (half_pos hε).le
  intro x hx y hy
  simp only [mem_preimage, mem_singleton_iff] at hx hy
  exact (hfiber x y (hx.trans hy.symm)).le

end TopologyByExample.PseudoArcConstruction
