/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Normed.Operator.NNNorm
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Spaces.DomainTheory.Bundle01
public import TopologyByExample.Spaces.Polish.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle02
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Spaces.Polish.Bundle07`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.PseudoArc
section _Consolidated_001

/-!
# The pseudo-arc and its properties

Consolidated module combining the following components:
- `PseudoArc`: A nondegenerate hereditarily indecomposable planar continuum
- `PseudoArcArcLike`: Small-fiber maps from the constructed continuum to the interval
- `PseudoArcProperties`: Further properties of the pseudo-arc
- `PseudoArcEndpoints`: Prescribing the two endpoints of the plane construction

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## A nondegenerate hereditarily indecomposable planar continuum -/

noncomputable section
open Set NNReal
open TopologyByExample.PseudoArcChains

namespace TopologyByExample.PseudoArcConstruction

/-- A straight rectangle chain together with a controlled global plane chart. -/
structure ChartChain where
  /-- The number of horizontal spacing intervals. -/
  intervals : ℕ
  /-- The endpoint centers are distinct. -/
  intervals_pos : 0 < intervals
  /-- The vertical radius of the straight links. -/
  height : ℝ
  /-- The links have positive height. -/
  height_pos : 0 < height
  /-- The global plane chart used to draw the chain. -/
  chart : (ℝ × ℝ) ≃ₜ (ℝ × ℝ)
  /-- The chart retains the origin. -/
  chart_zero : chart (0, 0) = (0, 0)
  /-- The chart retains the right endpoint. -/
  chart_one : chart (1, 0) = (1, 0)
  /-- A Lipschitz constant for the chart. -/
  constant : ℝ≥0
  /-- The chosen bound is positive. -/
  constant_pos : 0 < constant
  /-- The chart satisfies the bound. -/
  lipschitz_chart : LipschitzWith constant chart

/-- The open plane chain drawn by the chart. -/
def ChartChain.chain (S : ChartChain) : OpenChain (ℝ × ℝ) :=
  (rectangleChain S.intervals (1 / (S.intervals : ℝ)) S.height
    (by have := S.intervals_pos; positivity) S.height_pos).map S.chart

/-- Every drawn chain retains the origin. -/
theorem ChartChain.zero_mem (S : ChartChain) : (0, 0) ∈ S.chain.support := by
  rw [chain, OpenChain.support_map]
  exact ⟨(0, 0), zero_mem_rectangleChain S.intervals _ S.height_pos, S.chart_zero⟩

/-- Every drawn chain retains the right endpoint. -/
theorem ChartChain.one_mem (S : ChartChain) : (1, 0) ∈ S.chain.support := by
  have hN : (S.intervals : ℝ) ≠ 0 := by exact_mod_cast S.intervals_pos.ne'
  rw [chain, OpenChain.support_map]
  refine ⟨(1, 0), ?_, S.chart_one⟩
  simpa only [one_div_mul_cancel hN] using end_mem_rectangleChain S.intervals
    (show 0 < 1 / (S.intervals : ℝ) by have := S.intervals_pos; positivity) S.height_pos

/-- Each drawn chain admits an arbitrarily crooked closure refinement of the same form. -/
theorem ChartChain.exists_next (S : ChartChain) {ρ : ℝ} (hρ : 0 < ρ) :
    ∃ T : ChartChain, T.chain.ClosureRefines S.chain ∧ T.chain.MetricCrooked ρ := by
  have hK : (0 : ℝ) < S.constant := by exact_mod_cast S.constant_pos
  obtain ⟨n, hn, ε, η, hε, hη, hrefine, hcrooked⟩ :=
    exists_crooked_plane_refinement S.intervals S.intervals_pos S.height_pos (div_pos hρ hK)
  let w := crookedWalk n
  let g := traversalChart w.normalized w.continuous_normalized ε hε.ne'
  let L : ℝ≥0 := ⟨(w.length : ℝ) / n, by positivity⟩
  let K := max (L + 1) (‖ε‖₊ * (1 + L + 1))
  have hKpos : 0 < K := lt_of_lt_of_le (by positivity) (le_max_left _ _)
  have hg : LipschitzWith K g :=
    lipschitz_traversalChart w.normalized w.continuous_normalized (w.lipschitz_normalized hn) hε.ne'
  let T : ChartChain :=
    { intervals := w.length
      intervals_pos := w.length_pos hn
      height := η
      height_pos := hη
      chart := g.trans S.chart
      chart_zero := by
        change S.chart (g (0, 0)) = (0, 0)
        rw [traversalChart_zero _ _ _ w.normalized_zero, S.chart_zero]
      chart_one := by
        change S.chart (g (1, 0)) = (1, 0)
        rw [traversalChart_one _ _ _ (w.normalized_one hn), S.chart_one]
      constant := S.constant * K
      constant_pos := mul_pos S.constant_pos hKpos
      lipschitz_chart := S.lipschitz_chart.comp hg }
  have he : T.chain = (w.planeChain hn ε η hε hη).map S.chart := by
    dsimp only [ChartChain.chain, T, CrookedWalk.planeChain]
    exact (OpenChain.map_map _ _ _).symm
  refine ⟨T, ?_, ?_⟩
  · rw [he]
    exact hrefine.map S.chart
  · rw [he]
    have h := hcrooked.map S.chart S.constant_pos S.lipschitz_chart
    simpa only [mul_div_cancel₀ _ hK.ne'] using h

/-- Select one of the proved crooked refinements. -/
def ChartChain.next (S : ChartChain) (ρ : ℝ) (hρ : 0 < ρ) : ChartChain :=
  (S.exists_next hρ).choose

/-- The selected successor is a closure refinement. -/
theorem ChartChain.next_closureRefines (S : ChartChain) (ρ : ℝ) (hρ : 0 < ρ) :
    (S.next ρ hρ).chain.ClosureRefines S.chain := (S.exists_next hρ).choose_spec.1

/-- The selected successor obeys the requested crookedness bound. -/
theorem ChartChain.next_metricCrooked (S : ChartChain) (ρ : ℝ) (hρ : 0 < ρ) :
    (S.next ρ hρ).chain.MetricCrooked ρ := (S.exists_next hρ).choose_spec.2

/-- Start with two overlapping rectangles along the unit interval. -/
def initial : ChartChain where
  intervals := 1
  intervals_pos := by decide
  height := 1
  height_pos := by norm_num
  chart := Homeomorph.refl _
  chart_zero := rfl
  chart_one := rfl
  constant := 1
  constant_pos := by norm_num
  lipschitz_chart := LipschitzWith.id

/-- The recursively chosen sequence of increasingly crooked plane chains. -/
def stage : ℕ → ChartChain
  | 0 => initial
  | n + 1 => (stage n).next (1 / (n + 2 : ℝ)) (by positivity)

/-- Each stage closure-refines its predecessor. -/
theorem stage_closureRefines (n : ℕ) : (stage (n + 1)).chain.ClosureRefines (stage n).chain :=
  (stage n).next_closureRefines _ _

/-- The successor stages have shrinking crookedness bounds. -/
theorem stage_metricCrooked (n : ℕ) : (stage (n + 1)).chain.MetricCrooked (1 / (n + 2 : ℝ)) :=
  (stage n).next_metricCrooked _ _

/-- The initial chain is bounded. -/
theorem initial_hasMesh : initial.chain.HasMesh 4 := by
  have h := (rectangleChain_hasMesh 1 (by norm_num : (0 : ℝ) < 1)
    (by norm_num : (0 : ℝ) < 1)).map (Homeomorph.refl (ℝ × ℝ))
      (by norm_num : (0 : ℝ≥0) < 1) LipschitzWith.id
  convert h using 1 <;> norm_num [ChartChain.chain, initial]

/-- Every positive error admits a stage crooked to that accuracy. -/
theorem exists_metricCrooked {ε : ℝ} (hε : 0 < ε) : ∃ n, (stage n).chain.MetricCrooked ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨n + 1, (stage_metricCrooked n).mono ?_⟩
  have hle : 1 / (n + 2 : ℝ) ≤ 1 / (n + 1 : ℝ) := by
    apply one_div_le_one_div_of_le (by positivity)
    linarith
  exact (hle.trans_lt hn).le

/-- All sufficiently late stages have any prescribed positive mesh bound. -/
theorem stage_fine (ε : ℝ) (hε : 0 < ε) :
    ∃ N, ∀ n, N ≤ n → (stage n).chain.HasMesh ε := by
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
  refine ⟨m + 1, ?_⟩
  intro n hn
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show n ≠ 0 by omega)
  have hle : 1 / (k + 2 : ℝ) ≤ 1 / (m + 1 : ℝ) := by
    apply one_div_le_one_div_of_le (by positivity)
    have hmk : m ≤ k := by omega
    exact_mod_cast (show m + 1 ≤ k + 2 by omega)
  exact ((stage_metricCrooked k).mono (hle.trans_lt hm).le).hasMesh

/-- The planar limit of the constructed chain sequence. -/
def carrier : Set (ℝ × ℝ) := limitSet (fun n ↦ (stage n).chain)

/-- The origin belongs to the constructed limit. -/
theorem zero_mem_carrier : (0, 0) ∈ carrier := mem_limitSet fun n ↦ (stage n).zero_mem

/-- The other endpoint belongs to the constructed limit. -/
theorem one_mem_carrier : (1, 0) ∈ carrier := mem_limitSet fun n ↦ (stage n).one_mem

/-- The constructed planar limit is compact. -/
theorem isCompact_carrier : IsCompact carrier :=
  isCompact_limitSet (fun n ↦ (stage n).chain) stage_closureRefines initial_hasMesh

/-- The constructed planar limit is connected. -/
theorem isConnected_carrier : IsConnected carrier :=
  isConnected_limitSet (fun n ↦ (stage n).chain) stage_closureRefines initial_hasMesh
    stage_fine (fun n ↦ (stage n).zero_mem)

/-- Every subcontinuum of the constructed limit is indecomposable. -/
theorem hereditarily_indecomposable {S A B : Set (ℝ × ℝ)}
    (hS : IsPreconnected S) (hSK : S ⊆ carrier)
    (hAcompact : IsCompact A) (hA : IsPreconnected A)
    (hBcompact : IsCompact B) (hB : IsPreconnected B) (hunion : S = A ∪ B) :
    S = A ∨ S = B :=
  indecomposable_subcontinuum_of_metricCrooked (fun n ↦ (stage n).chain)
    (fun n ↦ iInter_subset _ n) (fun _ ↦ exists_metricCrooked)
    hS hSK hAcompact hA hBcompact hB hunion

/-- The limit is covered by arbitrarily fine finite plane chains. -/
theorem chainable (ε : ℝ) (hε : 0 < ε) :
    ∃ C : OpenChain (ℝ × ℝ), carrier ⊆ C.support ∧ C.HasMesh ε := by
  obtain ⟨n, hn⟩ := exists_metricCrooked hε
  exact ⟨(stage n).chain, iInter_subset _ n, hn.hasMesh⟩

/-- The plane subspace obtained by the crooked-chain construction. -/
abbrev Space := carrier

instance : Nonempty Space := ⟨⟨(0, 0), zero_mem_carrier⟩⟩

instance : Nontrivial Space := by
  refine ⟨⟨⟨(0, 0), zero_mem_carrier⟩, ⟨(1, 0), one_mem_carrier⟩, ?_⟩⟩
  intro h
  have h' := congrArg (fun x : Space ↦ x.val.1) h
  norm_num at h'

instance : CompactSpace Space := isCompact_iff_compactSpace.mp isCompact_carrier

instance : ConnectedSpace Space := isConnected_iff_connectedSpace.mp isConnected_carrier

end TopologyByExample.PseudoArcConstruction
end

/-! ## Small-fiber maps from the constructed continuum to the interval -/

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
end

/-! ## Further properties of the pseudo-arc -/

section
open Set Topology

namespace TopologyByExample
namespace PseudoArcConstruction

/-- Intersecting subcontinua of the constructed plane subspace are nested. -/
theorem hasNestedSubcontinua : HasNestedSubcontinua Space := by
  intro A B hAc hA hBc hB hAB
  let f : Space → ℝ × ℝ := Subtype.val
  obtain ⟨x, hxA, hxB⟩ := hAB
  have h := PseudoArcChains.nested_subcontinua_of_metricCrooked
    (fun n ↦ (stage n).chain) (fun n ↦ iInter_subset _ n) (fun _ ↦ exists_metricCrooked)
    (hAc.image continuous_subtypeVal) (hA.image f continuous_subtypeVal.continuousOn)
    (hBc.image continuous_subtypeVal) (hB.image f continuous_subtypeVal.continuousOn)
    (by rintro _ ⟨y, _, rfl⟩; exact y.property)
    (by rintro _ ⟨y, _, rfl⟩; exact y.property)
    ⟨f x, mem_image_of_mem f hxA, mem_image_of_mem f hxB⟩
  exact h.imp ((Set.image_subset_image_iff Subtype.val_injective).mp)
    ((Set.image_subset_image_iff Subtype.val_injective).mp)

/-- The pseudo-arc has only constant paths. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Space :=
  hasNestedSubcontinua.totallyPathDisconnectedSpace

/-- The nondegenerate pseudo-arc is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Space := by
  intro h
  have hs := hasNestedSubcontinua.subsingleton_of_locallyConnected
  exact not_subsingleton Space hs

/-- The compact nondegenerate pseudo-arc is not biconnected. -/
theorem not_biconnected : ¬BiconnectedSpace Space := not_biconnected_of_compact_metric

end PseudoArcConstruction

end TopologyByExample
end

/-! ## Prescribing the two endpoints of the plane construction -/

noncomputable section
open Set NNReal
open TopologyByExample.PseudoArcChains

namespace TopologyByExample.PseudoArcConstruction

/-- The complex affine map taking zero to `a` and one to `b`. -/
def complexEndpointChart (a b : ℂ) (hab : a ≠ b) : ℂ ≃ₜ ℂ where
  toFun z := (b - a) * z + a
  invFun z := (z - a) / (b - a)
  left_inv z := by field_simp [sub_ne_zero.mpr hab.symm]; ring
  right_inv z := by field_simp [sub_ne_zero.mpr hab.symm]; ring
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- The affine endpoint chart has a global Lipschitz bound. -/
theorem lipschitz_complexEndpointChart (a b : ℂ) (hab : a ≠ b) :
    LipschitzWith ‖b - a‖₊ (complexEndpointChart a b hab) := by
  apply LipschitzWith.of_dist_le_mul
  intro z w
  change dist ((b - a) * z + a) ((b - a) * w + a) ≤ _
  rw [dist_add_right, dist_eq_norm, ← mul_sub, norm_mul, dist_eq_norm]
  rfl

/-- A Lipschitz plane homeomorphism can prescribe the two normalized endpoints. -/
theorem exists_endpoint_chart (p q : ℝ × ℝ) (hpq : p ≠ q) :
    ∃ (h : (ℝ × ℝ) ≃ₜ (ℝ × ℝ)) (K : ℝ≥0),
      0 < K ∧ LipschitzWith K h ∧ h (0, 0) = p ∧ h (1, 0) = q := by
  let D := Complex.equivRealProdCLM
  let a := D.symm p
  let b := D.symm q
  have hab : a ≠ b := fun he ↦ hpq (D.symm.injective he)
  let g := complexEndpointChart a b hab
  let h := D.symm.toHomeomorph.trans (g.trans D.toHomeomorph)
  have hg := lipschitz_complexEndpointChart a b hab
  have hh := D.lipschitzWith.comp (hg.comp D.symm.lipschitzWith)
  refine ⟨h, ‖(D : ℂ →L[ℝ] ℝ × ℝ)‖₊ *
    (‖b - a‖₊ * ‖(D.symm : (ℝ × ℝ) →L[ℝ] ℂ)‖₊) + 1,
    by positivity, hh.weaken (by simp), ?_, ?_⟩
  · change D (g (D.symm (0, 0))) = p
    simp [D, g, complexEndpointChart, a]
  · change D (g (D.symm (1, 0))) = q
    simp [D, g, complexEndpointChart, a, b, Complex.equivRealProdCLM_symm_apply]

/-- The constructed sequence can retain any two distinct prescribed plane points. -/
theorem exists_sequence_with_endpoints (p q : ℝ × ℝ) (hpq : p ≠ q) :
    ∃ C : ℕ → OpenChain (ℝ × ℝ),
      (∀ n, (C (n + 1)).ClosureRefines (C n)) ∧
      (∀ ε > 0, ∃ n, (C n).MetricCrooked ε) ∧
      p ∈ limitSet C ∧ q ∈ limitSet C := by
  obtain ⟨h, K, hK, hlip, hp, hq⟩ := exists_endpoint_chart p q hpq
  refine ⟨fun n ↦ (stage n).chain.map h, ?_, ?_, ?_, ?_⟩
  · intro n
    exact (stage_closureRefines n).map h
  · intro ε hε
    have hK' : (0 : ℝ) < K := hK
    obtain ⟨n, hn⟩ := exists_metricCrooked (div_pos hε hK')
    refine ⟨n, ?_⟩
    simpa only [mul_div_cancel₀ _ hK'.ne'] using hn.map h hK hlip
  · apply mem_limitSet
    intro n
    rw [OpenChain.support_map]
    exact ⟨(0, 0), (stage n).zero_mem, hp⟩
  · apply mem_limitSet
    intro n
    rw [OpenChain.support_map]
    exact ⟨(1, 0), (stage n).one_mem, hq⟩

/-- A nondegenerate chainable continuum with nested subcontinua contains any prescribed pair. -/
theorem exists_continuum_with_endpoints (p q : ℝ × ℝ) (hpq : p ≠ q) :
    ∃ K : Set (ℝ × ℝ), IsCompact K ∧ IsConnected K ∧ p ∈ K ∧ q ∈ K ∧
      HasNestedSubcontinua K ∧
      ∀ ε > 0, ∃ C : OpenChain (ℝ × ℝ), K ⊆ C.support ∧ C.HasMesh ε := by
  obtain ⟨h, L, hL, hlip, hp, hq⟩ := exists_endpoint_chart p q hpq
  refine ⟨h '' carrier, isCompact_carrier.image h.continuous,
    isConnected_carrier.image h h.continuous.continuousOn,
    ⟨(0, 0), zero_mem_carrier, hp⟩, ⟨(1, 0), one_mem_carrier, hq⟩, ?_, ?_⟩
  · exact hasNestedSubcontinua.of_injective (h.image carrier).symm.continuous
      (h.image carrier).symm.injective
  · intro ε hε
    have hL' : (0 : ℝ) < L := hL
    obtain ⟨C, hcover, hmesh⟩ := chainable (ε / L) (div_pos hε hL')
    refine ⟨C.map h, ?_, ?_⟩
    · rw [OpenChain.support_map]
      exact image_mono hcover
    · simpa only [mul_div_cancel₀ _ hL'.ne'] using hmesh.map h hL hlip

end TopologyByExample.PseudoArcConstruction
end

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.PseudoArcNotPseudoContractible
section _Consolidated_002

/-!
# The pseudo-arc is not pseudo-contractible

A space `X` is *pseudo-contractible* if there are a compact connected space `C`, points
`b, c ∈ C` and a continuous map `H : X × C → X` with `H (·, b)` the identity and `H (·, c)`
constant. We show that the pseudo-arc is not, even allowing `C` to be any compact connected space.
This is a consequence of Sobolewski's characterization of pseudo-contractible chainable continua;
the proof adapts the obstruction of Illanes, *Pseudo-homotopies of the pseudo-arc*, Theorem 3.

* **Interval charts.** Keep both endpoint identities in the stage construction of the arc-like
  maps. Compactness makes two sufficiently short end intervals pull back close to their
  respective endpoints.
* **Folding.** The two endpoint components in opposite truncations are disjoint by hereditary
  indecomposability. Relative clopen neighbourhoods of them support a continuous fold of the
  interval coordinate.
* **The square.** A nonvanishing field pointing out on all four sides of the square of the
  pseudo-arc would descend, at the level of signs, to a forbidden cover of the ordinary square
  (the Brouwer argument for finite cubes).
* **Conclusion.** The folded coordinate produces a diamond on the square. A pseudo-contraction
  would supply a nonvanishing extension of its boundary data
  (`ExtendsNonvanishing.of_connectedSpace`), contradicting the two-dimensional obstruction.
  The two end regions of the interval chart are left unscaled; this can introduce an error of
  twice their width at each fold, which the choice of chart allows.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.PseudoArcPseudoContraction

open TopologyByExample.PseudoArcConstruction

/-- Retained left endpoint. -/
def p : Space := ⟨(0, 0), zero_mem_carrier⟩

/-- Retained right endpoint. -/
def q : Space := ⟨(1, 0), one_mem_carrier⟩

/-- The two retained endpoints are at distance one. -/
theorem dist_pq : dist p q = 1 := by
  simp [p, q, Subtype.dist_eq, Prod.dist_eq, Real.dist_eq]

/-- An endpoint-preserving version of `PseudoArcConstruction.arc_like`. -/
theorem charts {ε : ℝ} (hε : 0 < ε) :
    ∃ f : C(Space, unitInterval), Surjective f ∧ f p = 0 ∧ f q = 1 ∧
      ∀ x y, f x = f y → dist x y < ε := by
  obtain ⟨n, hn⟩ := exists_metricCrooked hε
  let S := stage n
  refine ⟨S.intervalMap, S.surjective_intervalMap, S.intervalMap_zero,
    S.intervalMap_one, fun x y h => ?_⟩
  obtain ⟨i, hx, hy⟩ := S.intervalMap_fiber_link (iInter_subset _ n) h
  exact hn.hasMesh i x.val hx y.val hy

/-- The chart is fine even for pairs whose coordinates differ by a small amount.
Reserve two small end regions at a distance at least half a unit from one another. -/
theorem fine {δ : ℝ} (hδ : 0 < δ) :
    ∃ (u : Space → ℝ) (a : ℝ), Continuous u ∧ u p = 0 ∧ u q = 1 ∧
      0 < a ∧ a < 1 - a ∧ (∀ x, u x ∈ Icc (0 : ℝ) 1) ∧
      (∀ x y, |u x - u y| ≤ 4 * a → dist x y < δ) ∧
      ∀ x y, u x = 1 - a → u y = a → 1 / 2 ≤ dist x y := by
  let ε := min δ (1 / 4)
  have hε : 0 < ε := lt_min hδ (by norm_num)
  obtain ⟨f, _, hp, hq, hs⟩ := charts hε
  let u : Space → ℝ := fun x => (f x : ℝ)
  have hu : Continuous u := continuous_subtypeVal.comp f.continuous
  have hu0 : u p = 0 := by simp [u, hp]
  have hu1 : u q = 1 := by simp [u, hq]
  let T := {z : Space × Space | ε ≤ dist z.1 z.2}
  have ht : IsClosed T := isClosed_le continuous_const (continuous_fst.dist continuous_snd)
  have hfar (z) (hz : z ∈ T) : 0 < |u z.1 - u z.2| :=
    abs_pos.mpr (sub_ne_zero.mpr fun he => (hs z.1 z.2 (Subtype.ext he)).not_ge hz)
  obtain ⟨r, hr, hr'⟩ := exists_pos_forall_le_of_isCompact ht.isCompact
    (((hu.comp continuous_fst).sub (hu.comp continuous_snd)).abs) hfar
  obtain ⟨a, ha, ha'⟩ := exists_between (lt_min (show 0 < r / 4 by positivity)
    (show (0 : ℝ) < 1 / 2 by norm_num))
  obtain ⟨har, ha2⟩ := lt_min_iff.mp ha'
  have near (x y) (h : |u x - u y| ≤ 4 * a) : dist x y < ε := by
    by_contra! h'
    have h'' : r ≤ |u x - u y| := hr' (x, y) h'
    linarith
  refine ⟨u, a, hu, hu0, hu1, ha, by linarith, fun x => (f x).property, fun x y h =>
    (near x y h).trans_le (min_le_left _ _), fun x y hx hy => ?_⟩
  have hxp : dist x q < 1 / 4 :=
    (near x q (by rw [abs_le]; constructor <;> linarith)).trans_le (min_le_right _ _)
  have hyp : dist y p < 1 / 4 :=
    (near y p (by rw [abs_le]; constructor <;> linarith)).trans_le (min_le_right _ _)
  linarith [dist_triangle p y q, dist_triangle y x q, dist_comm y p, dist_comm x y, dist_pq]

/-- A single scale works for every parameter, by compactness. -/
theorem uniform_scale {C : Type*} [TopologicalSpace C] [CompactSpace C] (H : Space × C → Space)
    (hH : Continuous H) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x y : Space, dist x y < δ →
      ∀ c, dist (H (x, c)) (H (y, c)) < 1 / 2 := by
  let bad := {z : (Space × Space) × C |
    1 / 2 ≤ dist (H (z.1.1, z.2)) (H (z.1.2, z.2))}
  have hbad : IsClosed bad := isClosed_le continuous_const (by fun_prop)
  have hc := hbad.isCompact.image continuous_fst
  have hn : ∀ z ∈ Prod.fst '' bad, 0 < dist z.1 z.2 := by
    rintro _ ⟨⟨⟨x, y⟩, c⟩, hz, rfl⟩
    change 0 < dist x y
    apply dist_pos.mpr
    rintro rfl
    norm_num [bad] at hz
  obtain ⟨δ, hd, hmin⟩ :=
    exists_pos_forall_le_of_isCompact hc (continuous_fst.dist continuous_snd) hn
  refine ⟨δ, hd, fun x y h c => lt_of_not_ge fun hk => ?_⟩
  exact h.not_ge (hmin (x, y) ⟨((x, y), c), hk, rfl⟩)

private def component (L : Set Space) (x : L) :=
  (Subtype.val : L → Space) '' connectedComponent x

private theorem compact_component {L : Set Space} (hL : IsClosed L) (x : L) :
    IsCompact (component L x) := by
  have : CompactSpace L := isCompact_iff_compactSpace.mp hL.isCompact
  exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal

private theorem avoid {L K : Set Space} (hL : IsClosed L) (x : L)
    (hK : IsClosed K) (h : Disjoint K (component L x)) :
    ∃ A : Set Space, IsClosed A ∧ x.val ∈ A ∧ A ⊆ L ∧
      frontier A ⊆ frontier L ∧ Disjoint K A := by
  have : CompactSpace L := isCompact_iff_compactSpace.mp hL.isCompact
  have hd : Disjoint ((Subtype.val : L → Space) ⁻¹' K) (connectedComponent x) :=
    disjoint_left.mpr fun y hy hc => disjoint_left.mp h hy ⟨y, hc, rfl⟩
  rw [connectedComponent_eq_iInter_isClopen] at hd
  obtain ⟨I, hI⟩ := (hK.preimage
    (show Continuous (Subtype.val : L → Space) from continuous_subtypeVal)).isCompact
    |>.elim_finite_subfamily_closed (fun s : {s : Set L // IsClopen s ∧ x ∈ s} => s.val)
      (fun s : {s : Set L // IsClopen s ∧ x ∈ s} => s.property.1.1) hd
  let V := ⋂ s ∈ I, s.val
  have hv : IsClopen V := isClopen_biInter_finset fun s _ => s.property.1
  have hx : x ∈ V := mem_iInter₂.mpr fun s _ => s.property.2
  let A := (Subtype.val : L → Space) '' V
  have ha : IsClosed A := hL.isClosedMap_subtypeVal V hv.1
  have hl : A ⊆ L := by rintro _ ⟨y, _, rfl⟩; exact y.property
  refine ⟨A, ha, ⟨x, hx, rfl⟩, hl, ?_, disjoint_left.mpr ?_⟩
  · obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp hv.2
    intro y hy
    refine ⟨subset_closure (hl (ha.frontier_subset hy)), fun hi => hy.2 ?_⟩
    have hs : U ∩ interior L ⊆ A :=
      fun z hz => ⟨⟨z, interior_subset hz.2⟩, he ▸ hz.1, rfl⟩
    refine interior_maximal hs (hu.inter isOpen_interior) ⟨?_, hi⟩
    obtain ⟨z, hz, rfl⟩ := ha.frontier_subset hy
    exact show z ∈ Subtype.val ⁻¹' U by rwa [he]
  · rintro _ hy ⟨z, hz, rfl⟩
    exact disjoint_left.mp hI hy hz

private theorem opposite_pieces {L R : Set Space} (hL : IsClosed L) (hR : IsClosed R)
    (hp : p ∈ L) (hq : q ∈ R) (hpr : p ∉ R) (hql : q ∉ L) :
    ∃ A B : Set Space, IsClosed A ∧ IsClosed B ∧ p ∈ A ∧ q ∈ B ∧ A ⊆ L ∧ B ⊆ R ∧
      frontier A ⊆ frontier L ∧ frontier B ⊆ frontier R ∧ Disjoint A B := by
  let x : L := ⟨p, hp⟩
  let y : R := ⟨q, hq⟩
  have hcx := compact_component hL x
  have hcy := compact_component hR y
  have h : Disjoint (component R y) (component L x) := by
    refine disjoint_left.mpr fun z hz hw => ?_
    rcases hasNestedSubcontinua _ _ hcy
      (isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn)
      hcx (isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn)
      ⟨z, hz, hw⟩ with h | h
    · obtain ⟨w, _, he⟩ := h (show q ∈ component R y from ⟨y, mem_connectedComponent, rfl⟩)
      exact hql (he ▸ w.property)
    · obtain ⟨w, _, he⟩ := h (show p ∈ component L x from ⟨x, mem_connectedComponent, rfl⟩)
      exact hpr (he ▸ w.property)
  obtain ⟨A, ha, hpa, hal, hfa, hd⟩ := avoid hL x hcy.isClosed h
  obtain ⟨B, hb, hqb, hbr, hfb, hab⟩ := avoid hR y ha hd.symm
  exact ⟨A, B, ha, hb, hpa, hqb, hal, hbr, hfa, hfb, hab⟩

/-- The outer arms of the fold are increasing, the middle arm decreasing.
The formulas meet along the two specified levels. -/
theorem fold (u : Space → ℝ) (hu : Continuous u) (hp : u p = 0) (hq : u q = 1)
    (a : ℝ) (ha : 0 < a) (ha' : a < 1 - a) :
    ∃ v : Space → ℝ, Continuous v ∧ v p = 0 ∧ v q = 3 - 4 * a ∧
      ∀ x, (v x = u x ∧ u x ≤ 1 - a) ∨ v x = 2 - 2 * a - u x ∨
        (v x = 2 - 4 * a + u x ∧ a ≤ u x) := by
  classical
  let L := {x | u x ≤ 1 - a}
  let R := {x | a ≤ u x}
  have hl : IsClosed L := isClosed_le hu continuous_const
  have hr : IsClosed R := isClosed_le continuous_const hu
  obtain ⟨A, B, hA, hB, hpa, hqb, hal, hbr, hfa, hfb, hab⟩ :=
    opposite_pieces hl hr (by change u p ≤ 1 - a; linarith)
      (by change a ≤ u q; linarith) (by change ¬ a ≤ u p; linarith)
      (by change ¬ u q ≤ 1 - a; linarith)
  let w := B.piecewise (fun x => 2 - 4 * a + u x) (fun x => 2 - 2 * a - u x)
  have hw : Continuous w := by
    refine continuous_piecewise ?_ (continuous_const.add hu).continuousOn
      (continuous_const.sub hu).continuousOn
    intro x hx
    have h : a ≤ u x := hr.frontier_subset (hfb hx)
    have he : u x = a := le_antisymm (le_of_not_gt fun h' => (hfb hx).2
      (interior_maximal (fun _ h => le_of_lt h) (isOpen_lt continuous_const hu) h')) h
    linarith
  let v := A.piecewise u w
  have hv : Continuous v := by
    refine continuous_piecewise ?_ hu.continuousOn hw.continuousOn
    intro x hx
    have h : u x ≤ 1 - a := hl.frontier_subset (hfa hx)
    have he : u x = 1 - a := le_antisymm h (le_of_not_gt fun h' => (hfa hx).2
      (interior_maximal (fun _ h => le_of_lt h) (isOpen_lt hu continuous_const) h'))
    have hx' := disjoint_left.mp hab (hA.frontier_subset hx)
    simp only [w, piecewise_eq_of_notMem _ _ _ hx']
    linarith
  refine ⟨v, hv, by simp [v, hpa, hp], ?_, ?_⟩
  · have hn : q ∉ A := disjoint_right.mp hab hqb
    simp [v, hn, w, hqb, hq]
    ring
  · intro x
    by_cases hx : x ∈ A
    · exact Or.inl ⟨by simp [v, hx], hal hx⟩
    by_cases hy : x ∈ B
    · exact Or.inr (Or.inr ⟨by simp [v, w, hx, hy], hbr hy⟩)
    · exact Or.inr (Or.inl (by simp [v, w, hx, hy]))

private abbrev I₂ := Fin 2 → unitInterval

private theorem crossing (A B : Fin 2 → Set I₂)
    (hA : ∀ i, IsClosed (A i)) (hB : ∀ i, IsClosed (B i))
    (hc : ∀ i x, x ∈ A i ∨ x ∈ B i)
    (hr : ∀ i (x : I₂), x i = 1 → x ∈ A i)
    (hl : ∀ i (x : I₂), x i = 0 → x ∈ B i) :
    ∃ x, ∀ i, x ∈ A i ∩ B i := by
  let d := fun (i : Fin 2) (x : I₂) => Metric.infDist x (A i) - Metric.infDist x (B i)
  have hd (i) : Continuous (d i) :=
    (Metric.continuous_infDist_pt _).sub (Metric.continuous_infDist_pt _)
  let f := fun (x : I₂) i => Set.projIcc (0 : ℝ) 1 zero_le_one ((x i : ℝ) + d i x)
  have hf : Continuous f := continuous_pi fun i => continuous_projIcc.comp
    ((continuous_subtypeVal.comp (continuous_apply i)).add (hd i))
  obtain ⟨x, hx⟩ := (TopologyByExample.PolishSpaces.fixedPointProperty_fin_unitInterval 2).out f hf
  refine ⟨x, fun i => ?_⟩
  have he : (f x i : ℝ) = (x i : ℝ) := congrArg (fun y : I₂ => (y i : ℝ)) hx
  simp only [f, coe_projIcc] at he
  constructor
  · by_contra hn
    have h1 : (x i : ℝ) < 1 :=
      lt_of_le_of_ne (x i).property.2 fun h => hn (hr i x (Subtype.ext h))
    have ha : (A i).Nonempty := ⟨fun _ => 1, hr i _ rfl⟩
    have hd' : 0 < d i x := by
      simp only [d, Metric.infDist_zero_of_mem ((hc i x).resolve_left hn), sub_zero]
      exact ((hA i).notMem_iff_infDist_pos ha).mp hn
    exact he.symm.not_lt (lt_max_of_lt_right (lt_min h1 (lt_add_of_pos_right _ hd')))
  · by_contra hn
    have h0 : 0 < (x i : ℝ) :=
      lt_of_le_of_ne (x i).property.1 fun h => hn (hl i x (Subtype.ext h.symm))
    have hb : (B i).Nonempty := ⟨fun _ => 0, hl i _ rfl⟩
    have hd' : d i x < 0 := by
      simp only [d, Metric.infDist_zero_of_mem ((hc i x).resolve_right hn), zero_sub, neg_lt_zero]
      exact ((hB i).notMem_iff_infDist_pos hb).mp hn
    exact he.not_lt (max_lt h0 (min_lt_of_right_lt (add_lt_of_neg_right _ hd')))

/-- A continuous vector field on the pseudo-arc square cannot avoid zero while
pointing outwards on the four endpoint sides. -/
theorem square (F : (Fin 2 → Space) → Fin 2 → ℝ) (hF : Continuous F) (hn : ∀ x, F x ≠ 0)
    (hl : ∀ x i, x i = p → F x i < 0) (hr : ∀ x i, x i = q → 0 < F x i) : False := by
  obtain ⟨r, hpos, hbound⟩ := exists_pos_forall_le_of_isCompact isCompact_univ hF.norm
    (fun x _ => norm_pos_iff.mpr (hn x))
  obtain ⟨δ, hd, ht⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hF) r hpos
  obtain ⟨f, hf, hp, hq, hsmall⟩ := charts hd
  let π : (Fin 2 → Space) → I₂ := fun x i => f (x i)
  have hπ : IsClosedMap π :=
    (continuous_pi fun i => f.continuous.comp (continuous_apply i)).isClosedMap
  have hs : Surjective π := by
    intro x
    choose y hy using fun i => hf (x i)
    exact ⟨y, funext hy⟩
  let A := fun i => π '' {x | 0 ≤ F x i}
  let B := fun i => π '' {x | F x i ≤ 0}
  have hc (i) : Continuous (fun x => F x i) := (continuous_apply i).comp hF
  have hA (i) : IsClosed (A i) := hπ _ (isClosed_le continuous_const (hc i))
  have hB (i) : IsClosed (B i) := hπ _ (isClosed_le (hc i) continuous_const)
  have hab (i x) : x ∈ A i ∨ x ∈ B i := by
    obtain ⟨y, rfl⟩ := hs x
    exact (le_total 0 (F y i)).imp (fun h => ⟨y, h, rfl⟩) (fun h => ⟨y, h, rfl⟩)
  have hface (i : Fin 2) (x : I₂) (z : Space) (hz : x i = f z) :
      ∃ y : Fin 2 → Space, y i = z ∧ π y = x := by
    obtain ⟨y, rfl⟩ := hs x
    refine ⟨update y i z, update_self .., ?_⟩
    ext j : 1
    by_cases hij : j = i
    · subst j
      simpa [π] using hz.symm
    · simp [π, hij]
  have hright (i) (x : I₂) (hx : x i = 1) : x ∈ A i := by
    obtain ⟨y, hy, he⟩ := hface i x q (hx.trans hq.symm)
    exact ⟨y, (hr y i hy).le, he⟩
  have hleft (i) (x : I₂) (hx : x i = 0) : x ∈ B i := by
    obtain ⟨y, hy, he⟩ := hface i x p (hx.trans hp.symm)
    exact ⟨y, (hl y i hy).le, he⟩
  obtain ⟨w, hw⟩ := crossing A B hA hB hab hright hleft
  obtain ⟨x, hx⟩ := hs w
  have hclose (i : Fin 2) (y) (hy : π y = w) : |F x i - F y i| < r := by
    have he := hx.trans hy.symm
    have hxy := (dist_pi_lt_iff hd).mpr (fun j => hsmall (x j) (y j) (congrFun he j))
    exact (Real.dist_eq _ _).symm.trans_lt ((dist_pi_lt_iff hpos).mp (ht hxy) i)
  apply (hbound x (mem_univ _)).not_gt
  rw [pi_norm_lt_iff hpos]
  intro i
  obtain ⟨⟨y, hy, hy'⟩, ⟨z, hz, hz'⟩⟩ := hw i
  change 0 ≤ F y i at hy
  change F z i ≤ 0 at hz
  rw [Real.norm_eq_abs, abs_lt]
  constructor <;> linarith [(abs_lt.mp (hclose i y hy')).1, (abs_lt.mp (hclose i z hz')).2]

private def Arm (a t z : ℝ) : Prop :=
  (z = t ∧ t ≤ 1 - a) ∨ z = 2 - 2 * a - t ∨ (z = 2 - 4 * a + t ∧ a ≤ t)

private theorem first_arm {a t z : ℝ} (ha : 0 < a) (ht : t ∈ Icc (0 : ℝ) 1)
    (h : Arm a t z) (hz : |z - (1 - a)| ≤ 1 - 2 * a) :
    |t - (1 - a - |z - (1 - a)|)| ≤ 2 * a := by
  have h1 := ht.2
  have h2 := (abs_le.mp hz).2
  rw [abs_le]
  rcases h with ⟨h, h'⟩ | h | ⟨h, h'⟩ <;>
    rcases le_total 0 (z - (1 - a)) with he | he
  all_goals
    first | rw [abs_of_nonneg he] | rw [abs_of_nonpos he]
    constructor <;> linarith

private theorem second_arm {a t z : ℝ} (ha : 0 < a) (ht : t ∈ Icc (0 : ℝ) 1)
    (h : Arm a t z) (hz : |z - (2 - 3 * a)| ≤ 1 - 2 * a) :
    |t - (a + |z - (2 - 3 * a)|)| ≤ 2 * a := by
  have h1 := ht.1
  have h2 := (abs_le.mp hz).1
  rw [abs_le]
  rcases h with ⟨h, h'⟩ | h | ⟨h, h'⟩ <;>
    rcases le_total 0 (z - (2 - 3 * a)) with he | he
  all_goals
    first | rw [abs_of_nonneg he] | rw [abs_of_nonpos he]
    constructor <;> linarith

private theorem diamond {a : ℝ} {u v : Space → ℝ} (ha : 0 < a)
    (hu : ∀ x, u x ∈ Icc (0 : ℝ) 1) (hv : ∀ x, Arm a (u x) (v x)) (x y : Space)
    (h : |v x - (1 - a)| + |v y - (2 - 3 * a)| = 1 - 2 * a) :
    |u x - u y| ≤ 4 * a := by
  have hx := abs_le.mp (first_arm ha (hu x) (hv x)
    (by linarith [abs_nonneg (v y - (2 - 3 * a))]))
  have hy := abs_le.mp (second_arm ha (hu y) (hv y)
    (by linarith [abs_nonneg (v x - (1 - a))]))
  rw [abs_le]
  constructor <;> linarith

private theorem center {a : ℝ} {u v : Space → ℝ} (ha : a < 1 - a)
    (hv : ∀ x, Arm a (u x) (v x)) {x y : Space} (hx : v x = 1 - a)
    (hy : v y = 2 - 3 * a) : u x = 1 - a ∧ u y = a := by
  constructor
  · rcases hv x with ⟨h, h'⟩ | h | ⟨h, h'⟩ <;> linarith
  · rcases hv y with ⟨h, h'⟩ | h | ⟨h, h'⟩ <;> linarith

private abbrev Box := Fin 2 → Space
private abbrev Plane := Fin 2 → ℝ

/-- No continuous `H : P × C → P`, with `C` compact and connected, joins the identity of the
pseudo-arc `P` (at `b`) to a constant map (at `c`). -/
theorem false_of_pseudoContraction {C : Type*} [TopologicalSpace C] [CompactSpace C]
    [ConnectedSpace C] {H : Space × C → Space} (hH : Continuous H) (b c : C) (z : Space)
    (hb : ∀ x, H (x, b) = x) (hc : ∀ x, H (x, c) = z) : False := by
  obtain ⟨δ, hδ, hscale⟩ := uniform_scale H hH
  obtain ⟨u, a, hu, hup, huq, ha, ha', huI, hnear, hfar⟩ := fine hδ
  obtain ⟨v, hv, hvp, hvq, harms⟩ := fold u hu hup huq a ha ha'
  let d : Plane := ![1 - a, 2 - 3 * a]
  let r := 1 - 2 * a
  have hr : 0 < r := by unfold r; linarith
  have hd (i : Fin 2) : r < d i ∧ d i + r < 3 - 4 * a := by
    fin_cases i <;> simp [r, d] <;> constructor <;> linarith
  let E := fun (w : Box × C) (i : Fin 2) => v (H (w.1 i, w.2)) - d i
  have he : Continuous E := continuous_pi fun i => by unfold E; fun_prop
  let V := fun (x : Box) => E (x, b)
  have hV : Continuous V := he.comp (continuous_id.prodMk continuous_const)
  have hval (x : Box) (i : Fin 2) : V x i = v (x i) - d i := by simp [V, E, hb]
  let ρ := fun (x : Box) => |V x 0| + |V x 1|
  have hρ : Continuous ρ := by unfold ρ; fun_prop
  have hle (x : Box) (i : Fin 2) : |V x i| ≤ ρ x := by
    rw [show ρ x = |V x 0| + |V x 1| from rfl]
    fin_cases i
    · exact le_add_of_nonneg_right (abs_nonneg _)
    · exact le_add_of_nonneg_left (abs_nonneg _)
  let S := {x : Box | ρ x = r}
  have hS : IsClosed S := isClosed_eq hρ continuous_const
  have hne (x : Box) (hx : x ∈ S) (t : C) : E (x, t) ≠ 0 := by
    intro h
    have h0 : v (H (x 0, t)) = 1 - a := sub_eq_zero.mp (congrFun h 0)
    have h1 : v (H (x 1, t)) = 2 - 3 * a := sub_eq_zero.mp (congrFun h 1)
    obtain ⟨h0', h1'⟩ := center (u := u) ha' harms h0 h1
    have hxy : |u (x 0) - u (x 1)| ≤ 4 * a := by
      apply diamond ha huI (v := v) harms
      change |V x 0| + |V x 1| = r at hx
      rw [hval, hval] at hx
      exact hx
    exact (hscale _ _ (hnear _ _ hxy) t).not_ge (hfar _ _ h0' h1')
  have hend : ExtendsNonvanishing S (fun x => E (x, c)) := by
    refine ⟨_, he.comp (continuous_id.prodMk continuous_const), ?_, fun _ _ => rfl⟩
    intro x h
    have h0 : v (H (x 0, c)) = 1 - a := sub_eq_zero.mp (congrFun h 0)
    have h1 : v (H (x 1, c)) = 2 - 3 * a := sub_eq_zero.mp (congrFun h 1)
    rw [hc] at h0 h1
    linarith
  obtain ⟨W, hw, hn, heq⟩ := ExtendsNonvanishing.of_connectedSpace hS E he hne b c hend
  let F := fun x => if ρ x ≤ r then W x else V x
  have hF : Continuous F := hw.if_le hV hρ continuous_const fun _ h => heq h
  have hnonzero (x) : F x ≠ 0 := by
    unfold F
    split
    · exact hn x
    · rename_i h
      intro hzero
      have : ρ x = 0 := by simp [ρ, hzero]
      exact h (this.trans_le hr.le)
  refine square F hF hnonzero ?_ ?_
  · intro x i hi
    have H : V x i = 0 - d i := by rw [hval, hi, hvp]
    have hout : ¬ ρ x ≤ r := by linarith [hle x i, (hd i).1, neg_le_abs (V x i)]
    simp only [F, ite_eq_right hout, H]
    linarith [(hd i).1]
  · intro x i hi
    have H : V x i = 3 - 4 * a - d i := by rw [hval, hi, hvq]
    have hout : ¬ ρ x ≤ r := by linarith [hle x i, (hd i).2, le_abs_self (V x i)]
    simp only [F, ite_eq_right hout, H]
    linarith [(hd i).2]

end TopologyByExample.PseudoArcPseudoContraction

namespace TopologyByExample.PseudoArcConstruction

/-- **The pseudo-arc is not pseudo-contractible.** There are no compact connected space `C`,
points `a, b ∈ C`, point `x₀` of the pseudo-arc and continuous map `F : P × C → P` with
`F (·, a)` the identity and `F (·, b)` constantly `x₀`. -/
theorem not_pseudoContractible :
    ¬ ∃ (C : Type) (_ : TopologicalSpace C) (a b : C) (x₀ : Space) (F : Space × C → Space),
      CompactSpace C ∧ ConnectedSpace C ∧ Continuous F ∧ (∀ x, F (x, a) = x) ∧
        ∀ x, F (x, b) = x₀ := by
  rintro ⟨C, _, a, b, x₀, F, _, _, hF, ha, hb⟩
  exact PseudoArcPseudoContraction.false_of_pseudoContraction hF a b x₀ ha hb

end TopologyByExample.PseudoArcConstruction

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.RefinedErdosInfinity
section _Consolidated_003

/-!
# A nonregular dispersion-point refinement

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample
namespace RefinedErdosInfinity

/-- A convergent countable set with dense complement exists at the dispersion point. -/
theorem exists_deletedSet :
    ∃ K : Set CompleteErdosInfinity, K.Countable ∧ CompleteErdosInfinity.point ∉ K ∧
      CompleteErdosInfinity.point ∈ closure K ∧
      IsClosed (insert CompleteErdosInfinity.point K) ∧ Dense Kᶜ := by
  let : Nontrivial CompleteErdosInfinity :=
    ⟨⟨CompleteErdosInfinity.ofErdos 0, CompleteErdosInfinity.point,
      CompleteErdosInfinity.ofErdos_ne_point 0⟩⟩
  let : ConnectedSpace CompleteErdosInfinity := ⟨inferInstance⟩
  exact exists_refinement_sequence_set CompleteErdosInfinity.point

/-- The countable set whose complement is declared open. -/
def deletedSet : Set CompleteErdosInfinity := exists_deletedSet.choose

/-- The chosen set's convergence and density properties. -/
theorem deletedSet_spec : deletedSet.Countable ∧ CompleteErdosInfinity.point ∉ deletedSet ∧
    CompleteErdosInfinity.point ∈ closure deletedSet ∧
    IsClosed (insert CompleteErdosInfinity.point deletedSet) ∧ Dense deletedSetᶜ :=
  exists_deletedSet.choose_spec

end RefinedErdosInfinity

/-- The complete Erdős dispersion space with the convergent set's complement made open. -/
def RefinedErdosInfinity : Type := CompleteErdosInfinity

namespace RefinedErdosInfinity

/-- The identity equivalence to the original space. -/
def toOriginal : RefinedErdosInfinity ≃ CompleteErdosInfinity := Equiv.refl _

instance : TopologicalSpace RefinedErdosInfinity :=
  induced toOriginal inferInstance ⊓ generateFrom {toOriginal ⁻¹' deletedSetᶜ}

/-- The original dispersion point. -/
def point : RefinedErdosInfinity := toOriginal.symm CompleteErdosInfinity.point

instance : Nonempty RefinedErdosInfinity := ⟨point⟩

/-- The refinement map to the original space is continuous. -/
theorem continuous_toOriginal : Continuous toOriginal :=
  continuous_iff_le_induced.mpr inf_le_left

instance : FunctionallyHausdorffSpace RefinedErdosInfinity :=
  FunctionallyHausdorffSpace.of_injective_continuous toOriginal.injective continuous_toOriginal

instance : PreconnectedSpace RefinedErdosInfinity := by
  change @PreconnectedSpace CompleteErdosInfinity
    (induced id inferInstance ⊓ generateFrom {deletedSetᶜ})
  rw [induced_id]
  exact preconnectedSpace_dense_refinement deletedSet_spec.2.2.2.2

/-- The old limit point prevents regularity of the refined topology. -/
theorem not_regularSpace : ¬ RegularSpace RefinedErdosInfinity := by
  change ¬ @RegularSpace CompleteErdosInfinity
    (induced id inferInstance ⊓ generateFrom {deletedSetᶜ})
  rw [induced_id]
  exact not_regularSpace_open_refinement deletedSet_spec.2.2.2.2 deletedSet_spec.2.1
    (by simpa using deletedSet_spec.2.2.1)

/-- The added open set has no regular open neighbourhood basis at the dispersion point. -/
theorem not_semiregularSpace : ¬ SemiregularSpace RefinedErdosInfinity := by
  change ¬ @SemiregularSpace CompleteErdosInfinity
    (induced id inferInstance ⊓ generateFrom {deletedSetᶜ})
  rw [induced_id]
  exact not_semiregularSpace_open_refinement deletedSet_spec.2.2.2.2 deletedSet_spec.2.1
    (by simpa using deletedSet_spec.2.2.1)

instance : SecondCountableTopology RefinedErdosInfinity :=
  secondCountableTopology_inf
    (secondCountableTopology_induced RefinedErdosInfinity CompleteErdosInfinity toOriginal)
    (@SecondCountableTopology.mk _ (generateFrom _) ⟨_, countable_singleton _, rfl⟩)

instance : HasDispersionPoint RefinedErdosInfinity where
  exists_point := by
    refine ⟨point, isTotallyDisconnected_of_image continuous_toOriginal.continuousOn
      toOriginal.injective ?_⟩
    have hs : toOriginal '' ({point}ᶜ : Set RefinedErdosInfinity) ⊆
        {CompleteErdosInfinity.point}ᶜ := by
      rintro _ ⟨x, hx, rfl⟩
      intro he
      apply hx
      exact toOriginal.injective he
    exact fun S hS hconn =>
      CompleteErdosInfinity.isTotallyDisconnected_compl_point S (hS.trans hs) hconn

instance : MetacompactSpace RefinedErdosInfinity := by
  change @MetacompactSpace CompleteErdosInfinity
    (induced id inferInstance ⊓ generateFrom {deletedSetᶜ})
  rw [induced_id]
  exact metacompactSpace_open_refinement (fun _ => inferInstance)

instance : BaireSpace RefinedErdosInfinity := by
  let : BaireSpace (deletedSetᶜ : Set CompleteErdosInfinity) :=
    deletedSet_spec.1.isGδ_compl.baireSpace_of_dense deletedSet_spec.2.2.2.2
  change @BaireSpace CompleteErdosInfinity
    (induced id inferInstance ⊓ generateFrom {deletedSetᶜ})
  rw [induced_id]
  exact baireSpace_dense_refinement deletedSet_spec.2.2.2.2

/-- The refinement has the same underlying cardinality as the original space. -/
theorem cardinalityContinuum : CardinalityContinuum RefinedErdosInfinity :=
  CompleteErdosInfinity.cardinalityContinuum

/-- Sigma-compactness would pass continuously to the original space. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace RefinedErdosInfinity := by
  intro h
  let := h
  have hs := isSigmaCompact_univ.image continuous_toOriginal
  rw [Set.image_univ_of_surjective toOriginal.surjective] at hs
  exact CompleteErdosInfinity.not_sigmaCompactSpace (isSigmaCompact_univ_iff.mp hs)

/-- Pseudocompactness would make the original second-countable metric space compact. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace RefinedErdosInfinity := by
  intro h
  let := h
  let : PseudocompactSpace CompleteErdosInfinity :=
    PseudocompactSpace.of_surjective continuous_toOriginal toOriginal.surjective
  let : CountablyCompactSpace CompleteErdosInfinity :=
    countablyCompactSpace_of_limitPointCompact
      limitPointCompact_of_normalSpace_of_pseudocompactSpace
  let : CompactSpace CompleteErdosInfinity := LindelofSpace.compactSpace
  exact CompleteErdosInfinity.not_sigmaCompactSpace inferInstance

end RefinedErdosInfinity
end TopologyByExample

end
end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.ReverseNatExtensionCantor
section _Consolidated_004

/-!
# The reverse-natural extension of the Cantor set

Applying `ReverseNatExtension` to `ℕ → Bool` yields a ZFC example of a T₀, non-T₁, completely
normal, ultraconnected (hence strongly connected and path connected) space that is not arc
connected, not locally connected, not biconnected, not scattered, and not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The reverse-natural extension of the Cantor set. -/
abbrev ReverseNatExtensionCantor : Type := ReverseNatExtension (ℕ → Bool)

namespace ReverseNatExtensionCantor

/-- `ReverseNatExtensionCantor` is nonempty. -/
theorem nonempty : Nonempty ReverseNatExtensionCantor := inferInstance

/-- `ReverseNatExtensionCantor` is nontrivial. -/
theorem nontrivial : Nontrivial ReverseNatExtensionCantor := inferInstance

/-- `ReverseNatExtensionCantor` is T₀. -/
theorem t0Space : T0Space ReverseNatExtensionCantor := inferInstance

/-- `ReverseNatExtensionCantor` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace ReverseNatExtensionCantor := inferInstance

/-- `ReverseNatExtensionCantor` is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace ReverseNatExtensionCantor := by
  let _ : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
    TopologicalSpace.metrizableSpace_of_t3_secondCountable (ℕ → Bool)
  exact inferInstance

/-- `ReverseNatExtensionCantor` is not arc connected. -/
theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace ReverseNatExtensionCantor
    :=
  ReverseNatExtension.not_injectivelyPathConnectedSpace

/-- `ReverseNatExtensionCantor` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ReverseNatExtensionCantor := fun h ↦ by
  have hpre : PreconnectedSpace Bool :=
    (locallyConnectedSpace_pi_nat_iff.1 (ReverseNatExtension.locallyConnectedSpace_iff.1 h)).2
  exact not_subsingleton Bool subsingleton_of_discreteTopology_of_preconnectedSpace

/-- `ReverseNatExtensionCantor` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace ReverseNatExtensionCantor :=
  ReverseNatExtension.not_biconnectedSpace

/-- `ReverseNatExtensionCantor` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace ReverseNatExtensionCantor := fun h ↦
  not_subsingleton Bool (scatteredSpace_pi_nat_iff.1 (ReverseNatExtension.scatteredSpace_iff.1 h))

/-- `ReverseNatExtensionCantor` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace ReverseNatExtensionCantor :=
  ReverseNatExtension.not_countablyMetacompactSpace

end ReverseNatExtensionCantor

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.ScottArensBernsteinSpace
section _Consolidated_005

/-!
# The complete Bernstein space over Scott's modified Arens square

Applying `CompleteBernsteinSpace` to `ScottArensSquare` yields a ZFC example of an Urysohn,
countably metacompact, connected, locally connected, totally path disconnected space that is
neither functionally Hausdorff nor regular.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample

/-- The complete Bernstein space over Scott's modified Arens square. -/
abbrev ScottArensBernsteinSpace : Type := CompleteBernsteinSpace ScottArensSquare

namespace ScottArensBernsteinSpace

private instance nonempty_base : Nonempty ScottArensSquare :=
  ⟨⟨ArensPlane.mk 0 0, ScottArensSquare.isArensSet.left_mem⟩⟩

private instance nontrivial_base : Nontrivial ScottArensSquare :=
  ⟨⟨⟨ArensPlane.mk 0 0, ScottArensSquare.isArensSet.left_mem⟩,
    ⟨ArensPlane.mk 1 0, ScottArensSquare.isArensSet.right_mem⟩,
    fun h ↦ by
      have hx : (ArensPlane.mk 0 0).x = (ArensPlane.mk 1 0).x :=
        congrArg (fun p : ScottArensSquare ↦ p.val.x) h
      norm_num at hx⟩⟩

private theorem countablyMetacompactSpace_base : CountablyMetacompactSpace ScottArensSquare := by
  obtain ⟨f, hf⟩ := exists_surjective_nat ScottArensSquare
  refine countablyMetacompactSpace_of_closed_countablyCompact_cover (fun n ↦ {f n})
    (fun _ ↦ isClosed_singleton) (fun _ ↦ isCompact_singleton.isCountablyCompact) ?_
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨n, rfl⟩ := hf x
  exact mem_iUnion.2 ⟨n, rfl⟩

/-- `ScottArensBernsteinSpace` is nonempty. -/
theorem nonempty : Nonempty ScottArensBernsteinSpace := inferInstance

/-- `ScottArensBernsteinSpace` is nontrivial. -/
theorem nontrivial : Nontrivial ScottArensBernsteinSpace := inferInstance

/-- `ScottArensBernsteinSpace` is Urysohn (T₂½). -/
theorem t25Space : T25Space ScottArensBernsteinSpace := inferInstance

/-- `ScottArensBernsteinSpace` is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace ScottArensBernsteinSpace :=
  CompleteBernsteinSpace.not_functionallyHausdorffSpace_of_not
    ScottArensSquare.not_functionallyHausdorffSpace

/-- `ScottArensBernsteinSpace` is not regular. -/
theorem not_regularSpace : ¬RegularSpace ScottArensBernsteinSpace := by
  refine CompleteBernsteinSpace.not_regularSpace_of_not fun h ↦ ?_
  let _ : RegularSpace ScottArensSquare := h
  let _ : T3Space ScottArensSquare := inferInstance
  let _ : TopologicalSpace.MetrizableSpace ScottArensSquare :=
    TopologicalSpace.metrizableSpace_of_t3_secondCountable ScottArensSquare
  let _ : NormalSpace ScottArensSquare := inferInstance
  let _ : CompletelyRegularSpace ScottArensSquare := inferInstance
  exact ScottArensSquare.not_functionallyHausdorffSpace inferInstance

/-- `ScottArensBernsteinSpace` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace ScottArensBernsteinSpace := by
  let _ : CountablyMetacompactSpace ScottArensSquare := countablyMetacompactSpace_base
  exact inferInstance

/-- `ScottArensBernsteinSpace` is connected. -/
theorem connectedSpace : ConnectedSpace ScottArensBernsteinSpace := inferInstance

/-- `ScottArensBernsteinSpace` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace ScottArensBernsteinSpace := inferInstance

/-- `ScottArensBernsteinSpace` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace ScottArensBernsteinSpace := inferInstance

/-- `ScottArensBernsteinSpace` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace :
    TotallyPathDisconnectedSpace ScottArensBernsteinSpace := inferInstance

/-- `ScottArensBernsteinSpace` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace ScottArensBernsteinSpace :=
  CompleteBernsteinSpace.not_stronglyConnectedSpace

/-- `ScottArensBernsteinSpace` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace ScottArensBernsteinSpace :=
  CompleteBernsteinSpace.not_biconnectedSpace

end ScottArensBernsteinSpace

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.UltrafilterCantorCube
section _Consolidated_006

/-!
# A compact-open, SLH, Hausdorff space that is not countable dense homogeneous

Consider the generalized Cantor cube `X := I → Bool`, where `I := {A : Set ℕ // A ∈ 𝒰}` for
a fixed non-principal ultrafilter `𝒰 := Ultrafilter.of Filter.cofinite` on `ℕ`:

* `X` is compact and Hausdorff (`T2Space`, hence `T0Space`), so `Homeo(X)` is a compact-open
  topological group by Arens's theorem (`HomeoGroups.compact_t2_compactOpenHomeoGroup`).
* `X` is strongly locally homogeneous: every basic clopen cylinder `U = {y | ∀ i ∈ F, y i = x i}`
  admits the clopen-supported involution `z ↦ (if z ∈ U then z ⊕ a ⊕ b else z)` sending `a ↦ b`.
* `X` is not countable dense homogeneous:
  - By Fichtenholz–Kantorovich on `E = Finset ℕ × Finset (Finset ℕ)`, `X` has an explicit
    countable dense sequence `e : E → X`.
  - Modifying `e` via `d (k, n) A := if n ∈ A.val then e k A else false` produces a countable
    dense subset `D₁ := insert (const true) (range d)` in which no nontrivial sequence converges
    to `const true` (using the ultrafilter property of `𝒰`).
  - On the other hand, adding finite XORs of the coordinate indicators `cs m A := decide (A = A_m)`
    (for `A_m = {m}ᶜ ∈ 𝒰`) to `range e` produces a countable dense subset `D₂` in which every point
    is the limit of a nontrivial sequence in `D₂`.
  - Hence no autohomeomorphism can map `D₁` onto `D₂`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5061

open Set Filter Topology TopologicalSpace Function
open TopologyByExample TopologyByExample.OpenProblems

namespace UltrafilterCantorCube

/-- A fixed non-principal ultrafilter on `ℕ`. -/
def freeUltra : Ultrafilter ℕ := Ultrafilter.of Filter.cofinite

/-- Every cofinite subset of `ℕ` belongs to `freeUltra`. -/
theorem mem_freeUltra_of_cofinite {A : Set ℕ} (hA : Aᶜ.Finite) : A ∈ freeUltra :=
  Ultrafilter.of_le Filter.cofinite hA

/-- Coordinate index type: members of `freeUltra`. -/
abbrev Idx : Type := {A : Set ℕ // A ∈ freeUltra}

/-- Generalized Cantor cube `Idx → Bool`. -/
abbrev Cube : Type := Idx → Bool

/-- `Cube` is strongly locally homogeneous via clopen cylinder involutions. -/
theorem slh : StronglyLocallyHomogeneousSpace Cube := by
  classical
  refine ⟨fun x W hWo hxW ↦ ?_⟩
  rw [isOpen_pi_iff] at hWo
  obtain ⟨F, t, ht, hsub⟩ := hWo x hxW
  let U : Set Cube := {y : Cube | ∀ i ∈ F, y i = x i}
  have hUclopen : IsClopen U := by
    have heq : U = ⋂ i ∈ (F : Set Idx), (fun y : Cube ↦ y i) ⁻¹' {x i} := by
      ext y; simp [U]
    rw [heq]
    refine ⟨isClosed_biInter fun i _ ↦ (isClosed_discrete {x i}).preimage (continuous_apply i),
      F.finite_toSet.isOpen_biInter fun i _ ↦
        (isOpen_discrete {x i}).preimage (continuous_apply i)⟩
  have hxU : x ∈ U := fun _ _ ↦ rfl
  have hUW : U ⊆ W := fun y hy ↦ hsub fun i hi ↦ by
    rw [hy i hi]
    exact (ht i hi).2
  refine ⟨U, hUclopen.isOpen, hxU, hUW, fun a ha b hb ↦ ?_⟩
  let g : Cube → Cube := fun z i ↦ xor (z i) (xor (a i) (b i))
  have hg_cont : Continuous g :=
    continuous_pi fun i ↦
      (continuous_of_discreteTopology (f := fun c : Bool ↦ xor c (xor (a i) (b i)))).comp
        (continuous_apply i)
  have hg_invol : Involutive g := fun z ↦ funext fun i ↦ by
    change xor (xor (z i) (xor (a i) (b i))) (xor (a i) (b i)) = z i
    cases z i <;> cases a i <;> cases b i <;> rfl
  have hg_mem : ∀ z ∈ U, g z ∈ U := fun z hz i hi ↦ by
    change xor (z i) (xor (a i) (b i)) = x i
    rw [hz i hi, ha i hi, hb i hi]
    cases x i <;> rfl
  let f : Cube → Cube := fun z ↦ if z ∈ U then g z else z
  have hf_invol : Involutive f := fun z ↦ by
    by_cases hz : z ∈ U
    · simp only [f, hz, ↓reduceIte, hg_mem z hz, hg_invol z]
    · simp only [f, hz, ↓reduceIte]
  have hf_cont : Continuous f := by
    refine continuous_def.2 fun O hOo ↦ ?_
    have heq : f ⁻¹' O = (U ∩ g ⁻¹' O) ∪ (Uᶜ ∩ O) := by
      ext z
      by_cases hz : z ∈ U <;> simp [f, hz]
    rw [heq]
    exact (hUclopen.isOpen.inter (hOo.preimage hg_cont)).union
      (hUclopen.isClosed.isOpen_compl.inter hOo)
  refine ⟨⟨⟨f, f, hf_invol, hf_invol⟩, hf_cont, hf_cont⟩, ?_,
    fun z hz ↦ by change f z = z; simp [f, hz]⟩
  change f a = b
  simp only [f, ha, ↓reduceIte]
  funext i
  change xor (a i) (xor (a i) (b i)) = b i
  cases a i <;> cases b i <;> rfl

/-- Countable index type for the Fichtenholz–Kantorovich dense family. -/
abbrev FKIdx : Type := Finset ℕ × Finset (Finset ℕ)

open Classical in
/-- Explicit countable dense map `FKIdx → Cube`. -/
def fkMap (p : FKIdx) : Cube :=
  fun A ↦ decide ((p.1.filter (· ∈ A.val)) ∈ p.2)

open Classical in
private theorem exists_sep_finset (G : Finset Idx) :
    ∃ F : Finset ℕ, ∀ A ∈ G, ∀ B ∈ G, A ≠ B → F.filter (· ∈ A.val) ≠ F.filter (· ∈ B.val) := by
  induction G using Finset.induction_on with
  | empty => exact ⟨∅, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
  | insert A₀ S hA₀S ih =>
    obtain ⟨F₀, hF₀⟩ := ih
    have hex : ∀ B : S, ∃ n : ℕ, (n ∈ A₀.val) ≠ (n ∈ B.val.val) := fun B ↦ by
      by_contra hall
      push Not at hall
      have heq : A₀.val = B.val.val := Set.ext fun n ↦ by simpa using hall n
      exact hA₀S ((Subtype.ext heq).symm ▸ B.property)
    choose sep hsep using hex
    let F : Finset ℕ := F₀ ∪ S.attach.image sep
    refine ⟨F, fun A hA B hB hAB ↦ ?_⟩
    rcases Finset.mem_insert.1 hA with rfl | hAS
    · rcases Finset.mem_insert.1 hB with rfl | hBS
      · exact (hAB rfl).elim
      · intro heq
        let B' : S := ⟨B, hBS⟩
        have hmemF : sep B' ∈ F := Finset.mem_union_right _ (Finset.mem_image_of_mem sep
          (Finset.mem_attach S B'))
        have h1 := Finset.ext_iff.1 heq (sep B')
        simp only [Finset.mem_filter, hmemF, true_and] at h1
        exact hsep B' (propext h1)
    · rcases Finset.mem_insert.1 hB with rfl | hBS
      · intro heq
        let A' : S := ⟨A, hAS⟩
        have hmemF : sep A' ∈ F := Finset.mem_union_right _ (Finset.mem_image_of_mem sep
          (Finset.mem_attach S A'))
        have h1 := Finset.ext_iff.1 heq (sep A')
        simp only [Finset.mem_filter, hmemF, true_and] at h1
        exact hsep A' (propext h1.symm)
      · intro heq
        apply hF₀ A hAS B hBS hAB
        ext n
        simp only [Finset.mem_filter]
        constructor
        · rintro ⟨hnF₀, hnA⟩
          have h1 := (Finset.ext_iff.1 heq n).1
            (Finset.mem_filter.2 ⟨Finset.mem_union_left _ hnF₀, hnA⟩)
          exact ⟨hnF₀, (Finset.mem_filter.1 h1).2⟩
        · rintro ⟨hnF₀, hnB⟩
          have h1 := (Finset.ext_iff.1 heq n).2
            (Finset.mem_filter.2 ⟨Finset.mem_union_left _ hnF₀, hnB⟩)
          exact ⟨hnF₀, (Finset.mem_filter.1 h1).2⟩

open Classical in
private theorem dense_range_fkMap : Dense (range fkMap) := by
  rw [dense_iff_inter_open]
  intro W hWo ⟨x, hxW⟩
  rw [isOpen_pi_iff] at hWo
  obtain ⟨G, t, ht, hsub⟩ := hWo x hxW
  obtain ⟨F, hFsep⟩ := exists_sep_finset G
  let 𝒜 : Finset (Finset ℕ) :=
    (G.filter (fun A ↦ x A = true)).image (fun A ↦ F.filter (· ∈ A.val))
  refine ⟨fkMap (F, 𝒜), hsub fun A hAG ↦ ?_, ⟨(F, 𝒜), rfl⟩⟩
  have heq : fkMap (F, 𝒜) A = x A := by
    change decide ((F.filter (· ∈ A.val)) ∈ 𝒜) = x A
    cases hxA : x A with
    | true =>
      rw [decide_eq_true_iff]
      exact Finset.mem_image.2 ⟨A, Finset.mem_filter.2 ⟨hAG, hxA⟩, rfl⟩
    | false =>
      rw [decide_eq_false_iff_not]
      intro hmem
      obtain ⟨B, hB, hBA⟩ := Finset.mem_image.1 hmem
      obtain ⟨hBG, hxB⟩ := Finset.mem_filter.1 hB
      have hAB : A = B := by
        by_contra hne
        exact hFsep B hBG A hAG (Ne.symm hne) hBA
      rw [← hAB, hxA] at hxB
      exact Bool.false_ne_true hxB
  rw [heq]
  exact (ht A hAG).2

open Classical in
/-- Modified dense sequence `d (p, n) A := if n ∈ A then fkMap p A else false`. -/
def modMap (q : FKIdx × ℕ) : Cube :=
  fun A ↦ if q.2 ∈ A.val then fkMap q.1 A else false

open Classical in
private theorem dense_range_modMap : Dense (range modMap) := by
  rw [dense_iff_inter_open]
  intro W hWo hWne
  obtain ⟨y, hyW, p, rfl⟩ := dense_range_fkMap.inter_open_nonempty W hWo hWne
  rw [isOpen_pi_iff] at hWo
  obtain ⟨G, t, ht, hsub⟩ := hWo (fkMap p) hyW
  have hmemU : (⋂ A ∈ (G : Set Idx), A.val) ∈ freeUltra :=
    (Filter.biInter_mem G.finite_toSet).2 fun A _ ↦ A.property
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hmemU
  refine ⟨modMap (p, n), hsub fun A hAG ↦ ?_, ⟨(p, n), rfl⟩⟩
  have hnA : n ∈ A.val := mem_iInter₂.1 hn A hAG
  have heq : modMap (p, n) A = fkMap p A := by simp [modMap, hnA]
  rw [heq]
  exact (ht A hAG).2

open Classical in
private theorem not_tendsto_constTrue (u : ℕ → Cube) (hu : ∀ m, u m ∈ range modMap) :
    ¬Tendsto u atTop (𝓝 (fun _ : Idx ↦ true)) := by
  intro htend
  choose q hq using hu
  let ns : ℕ → ℕ := fun m ↦ (q m).2
  by_cases hfin : (range ns).Finite
  · have hinf : ∃ n₀ : ℕ, {m : ℕ | ns m = n₀}.Infinite := by
      by_contra hall
      push Not at hall
      have huniv : (univ : Set ℕ) = ⋃ n₀ ∈ range ns, {m : ℕ | ns m = n₀} := by
        ext m; simp
      have hufin : (univ : Set ℕ).Finite := huniv ▸ hfin.biUnion fun n₀ _ ↦ hall n₀
      exact Set.infinite_univ hufin
    obtain ⟨n₀, hn₀inf⟩ := hinf
    let A : Idx := ⟨{n₀}ᶜ, mem_freeUltra_of_cofinite (by simp)⟩
    have htA : Tendsto (fun m ↦ u m A) atTop (𝓝 true) :=
      (continuous_apply A).continuousAt.tendsto.comp htend
    rw [tendsto_atTop_nhds] at htA
    obtain ⟨N, hN⟩ := htA {true} rfl (isOpen_discrete _)
    obtain ⟨m, hm, hmN⟩ := (hn₀inf.sdiff (Set.finite_lt_nat N)).nonempty
    have hge : N ≤ m := not_lt.1 hmN
    have htrue : u m A = true := hN m hge
    rw [← hq m] at htrue
    have hnot : (q m).2 ∉ A.val := fun hmem ↦ hmem hm
    simp [modMap, hnot] at htrue
  · have hrinf : (range ns).Infinite := hfin
    have : Infinite (range ns) := hrinf.to_subtype
    let ι := Infinite.natEmbedding (range ns)
    let B₁ : Set ℕ := range (fun k : ℕ ↦ (ι (2 * k)).val)
    let B₂ : Set ℕ := range (fun k : ℕ ↦ (ι (2 * k + 1)).val)
    have hB₁inf : B₁.Infinite := Set.infinite_range_of_injective fun a b hab ↦ by
      have h1 := ι.injective (Subtype.ext hab)
      omega
    have hB₂inf : B₂.Infinite := Set.infinite_range_of_injective fun a b hab ↦ by
      have h1 := ι.injective (Subtype.ext hab)
      omega
    have hdisj : Disjoint B₁ B₂ := by
      rw [Set.disjoint_left]
      rintro _ ⟨a, rfl⟩ ⟨b, hab⟩
      have h1 := ι.injective (Subtype.ext hab)
      omega
    have hB_ex : ∃ B : Set ℕ, B ⊆ range ns ∧ B.Infinite ∧ Bᶜ ∈ freeUltra := by
      by_cases h1 : B₁ ∈ freeUltra
      · have h2 : B₂ ∉ freeUltra := fun h2 ↦ by
          have hemp : (B₁ ∩ B₂) ∈ freeUltra := Filter.inter_mem h1 h2
          rw [hdisj.inter_eq] at hemp
          exact freeUltra.empty_notMem hemp
        exact ⟨B₂, by rintro _ ⟨k, rfl⟩; exact (ι (2 * k + 1)).property, hB₂inf,
          (Ultrafilter.compl_mem_iff_notMem).2 h2⟩
      · exact ⟨B₁, by rintro _ ⟨k, rfl⟩; exact (ι (2 * k)).property, hB₁inf,
          (Ultrafilter.compl_mem_iff_notMem).2 h1⟩
    obtain ⟨B, hBsub, hBinf, hBcU⟩ := hB_ex
    let A : Idx := ⟨Bᶜ, hBcU⟩
    have htA : Tendsto (fun m ↦ u m A) atTop (𝓝 true) :=
      (continuous_apply A).continuousAt.tendsto.comp htend
    rw [tendsto_atTop_nhds] at htA
    obtain ⟨N, hN⟩ := htA {true} rfl (isOpen_discrete _)
    have hpre_inf : {m : ℕ | ns m ∈ B}.Infinite := by
      intro hpre_fin
      have hB_sub_img : B ⊆ ns '' {m : ℕ | ns m ∈ B} := fun b hb ↦ by
        obtain ⟨m, rfl⟩ := hBsub hb
        exact ⟨m, hb, rfl⟩
      exact hBinf ((hpre_fin.image ns).subset hB_sub_img)
    obtain ⟨m, hmB, hmN⟩ := (hpre_inf.sdiff (Set.finite_lt_nat N)).nonempty
    have hge : N ≤ m := not_lt.1 hmN
    have htrue : u m A = true := hN m hge
    rw [← hq m] at htrue
    have hnot : (q m).2 ∉ A.val := fun h ↦ h hmB
    simp [modMap, hnot] at htrue

/-- Distinct coordinate sequence `A_m = {m}ᶜ ∈ freeUltra`. -/
def coordSeq (m : ℕ) : Idx :=
  ⟨{m}ᶜ, mem_freeUltra_of_cofinite (by simp)⟩

private theorem coordSeq_injective : Injective coordSeq := fun m n h ↦ by
  have h1 : ({m}ᶜ : Set ℕ) = ({n}ᶜ : Set ℕ) := congrArg Subtype.val h
  have h2 : m ∉ ({n}ᶜ : Set ℕ) := by rw [← h1]; simp
  simpa using h2

open Classical in
/-- Coordinate indicator sequence converging to `const false`. -/
def indSeq (m : ℕ) : Cube :=
  fun A ↦ decide (A = coordSeq m)

/-- Pointwise XOR of a `Cube` point with a finite list of `indSeq` indicators. -/
def xorList (x : Cube) (l : List ℕ) : Cube :=
  fun A ↦ l.foldr (fun m b ↦ xor (indSeq m A) b) (x A)

/-- `Cube` is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace Cube := by
  intro hcdh
  let p0 : Cube := fun _ ↦ true
  let D1 : Set Cube := insert p0 (range modMap)
  have hD1c : D1.Countable := (countable_range modMap).insert p0
  have hD1d : Dense D1 := dense_range_modMap.mono (subset_insert p0 _)
  let D2 : Set Cube := range fun pair : FKIdx × List ℕ ↦ xorList (fkMap pair.1) pair.2
  have hD2c : D2.Countable := countable_range _
  have hD2d : Dense D2 :=
    dense_range_fkMap.mono (by rintro x ⟨p, rfl⟩; exact ⟨(p, []), rfl⟩)
  obtain ⟨h, hh⟩ := hcdh.out D1 D2 hD1c hD1d hD2c hD2d
  have hhp0 : h p0 ∈ D2 := hh ▸ ⟨p0, mem_insert p0 _, rfl⟩
  obtain ⟨⟨p, l⟩, hpl⟩ := hhp0
  let v : ℕ → Cube := fun m ↦ xorList (fkMap p) (m :: l)
  have hv_mem : ∀ m, v m ∈ D2 := fun m ↦ ⟨(p, m :: l), rfl⟩
  have hv_ne : ∀ m, v m ≠ h p0 := fun m heq ↦ by
    have hA := congrFun heq (coordSeq m)
    rw [← hpl] at hA
    change xor (indSeq m (coordSeq m)) (xorList (fkMap p) l (coordSeq m)) =
      xorList (fkMap p) l (coordSeq m) at hA
    have hind : indSeq m (coordSeq m) = true := by simp [indSeq]
    rw [hind] at hA
    cases xorList (fkMap p) l (coordSeq m) <;> simp at hA
  have hv_tend : Tendsto v atTop (𝓝 (h p0)) := by
    rw [← hpl, tendsto_pi_nhds]
    intro A
    by_cases hA : ∃ m₀ : ℕ, A = coordSeq m₀
    · obtain ⟨m₀, rfl⟩ := hA
      refine tendsto_atTop_nhds.2 fun U hU _ ↦ ⟨m₀ + 1, fun m hm ↦ ?_⟩
      have hne : coordSeq m₀ ≠ coordSeq m := fun heq ↦ by
        have := coordSeq_injective heq
        omega
      have hind : indSeq m (coordSeq m₀) = false := by simp [indSeq, hne]
      have heq : v m (coordSeq m₀) = xorList (fkMap p) l (coordSeq m₀) := by
        change xor (indSeq m (coordSeq m₀)) (xorList (fkMap p) l (coordSeq m₀)) = _
        rw [hind]; cases xorList (fkMap p) l (coordSeq m₀) <;> rfl
      rwa [heq]
    · push Not at hA
      refine tendsto_atTop_nhds.2 fun U hU _ ↦ ⟨0, fun m _ ↦ ?_⟩
      have hind : indSeq m A = false := by simp [indSeq, hA m]
      have heq : v m A = xorList (fkMap p) l A := by
        change xor (indSeq m A) (xorList (fkMap p) l A) = _
        rw [hind]; cases xorList (fkMap p) l A <;> rfl
      rwa [heq]
  let u : ℕ → Cube := fun m ↦ h.symm (v m)
  have hu_mem : ∀ m, u m ∈ range modMap := fun m ↦ by
    have hm1 : u m ∈ D1 := by
      have hv_img : v m ∈ h '' D1 := hh.symm ▸ hv_mem m
      obtain ⟨w, hwD1, hwm⟩ := hv_img
      have : u m = w := by simp [u, ← hwm]
      exact this ▸ hwD1
    rcases hm1 with hEq | hmem
    · exfalso
      apply hv_ne m
      have := congrArg h hEq
      simpa [u] using this
    · exact hmem
  have hu_tend : Tendsto u atTop (𝓝 p0) := by
    have h1 : Tendsto (fun m ↦ h.symm (v m)) atTop (𝓝 (h.symm (h p0))) :=
      h.symm.continuous.continuousAt.tendsto.comp hv_tend
    simpa [u] using h1
  exact not_tendsto_constTrue u hu_mem hu_tend

end UltrafilterCantorCube

end TopologyByExample.OpenProblems.Solutions.TbeOp5061

end

end _Consolidated_006
