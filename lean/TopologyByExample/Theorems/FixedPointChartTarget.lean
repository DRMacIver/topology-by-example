/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointNearbyChart
public import TopologyByExample.Theorems.FixedPointGraphIsotopy
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Approximating a target from a different chart

First choose a nearby copy of the parameter map landing on finitely
many lines of the second chart. Choose the ambient approximation there
before realising the nearby copy in the original chart. This order
allows the first move to absorb any loss of accuracy in the second.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

/-- Uniform control near a compact set, with only one argument required
to belong to the set. -/
theorem uniform_near_compact {Y Z : Type*} [MetricSpace Y] [MetricSpace Z]
    {K : Set Y} (hK : IsCompact K) {f : Y → Z} (hf : Continuous f)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ y ∈ K, ∀ x, dist x y < δ → dist (f x) (f y) < ε := by
  let U := {p : Y × Y | dist (f p.1) (f p.2) < ε}
  have hU : IsOpen U :=
    isOpen_lt ((hf.comp continuous_fst).dist (hf.comp continuous_snd)) continuous_const
  have hk := hK.image (continuous_id.prodMk continuous_id)
  obtain ⟨δ, hδ, hs⟩ := hk.exists_cthickening_subset_open hU (by
    rintro _ ⟨y, _, rfl⟩
    exact (dist_self _).trans_lt hε)
  refine ⟨δ, hδ, fun y hy x hxy ↦
    hs (mem_cthickening_of_dist_le (x, y) _ _ _ (mem_image_of_mem _ hy) ?_)⟩
  rw [Prod.dist_eq]
  exact max_le hxy.le ((dist_self _).trans_le hδ.le)

variable {m : ℕ} {P X : Type} [TopologicalSpace P] [CompactSpace P]
  [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- A target in a chart whose only changes take place between points
in the small central cube. -/
@[expose] def ChartTarget (f : V → V) : Prop :=
  Continuous f ∧ ∀ y, f y ≠ y → ‖y‖ ≤ 1 / 8 ∧ ‖f y‖ ≤ 1 / 8

omit [CompactSpace X] in
private theorem realise_graph_target (hm : 4 ≤ m) {e : V → X} (he : IsOpenEmbedding e)
    {p : P → V} (hp : Continuous p) (hG : OnLines (range p))
    {f : V → V} (hf : ChartTarget f) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy X, (∀ t y, y ∉ e '' ball 0 1 → H.map t y = y) ∧
      ∀ x, dist (H.map 1 (e (p x))) (e (f (p x))) < ε := by
  obtain ⟨δ, hδ, hu⟩ := uniform_near_compact (isCompact_range (hf.1.comp hp)) he.continuous hε
  have hd (y : V) (_ : y ∈ range p) : dist (f y) y ≤ 1 := by
    by_cases h : f y = y
    · rw [h, dist_self]; exact zero_le_one
    obtain ⟨h₁, h₂⟩ := hf.2 y h
    rw [dist_eq_norm]
    linarith [norm_sub_le (f y) y]
  obtain ⟨F, -, hs, hF⟩ := hG.approximate_by_isotopy hm (isCompact_range hp)
    hf.1.continuousOn (fun y _ ↦ hf.2 y) zero_le_one hd hδ
  obtain ⟨H, hH, hH'⟩ := extend_chart_isotopy he F (fun t y hy ↦
    hs t y (le_of_not_gt fun h ↦ hy (mem_ball_zero_iff.mpr h)))
  refine ⟨H, hH', fun x ↦ ?_⟩
  rw [hH]
  exact hu _ (mem_range_self x) _ (hF _ (mem_range_self x))

/-- Approximate the action of a chart target on a compact set that lies
on finitely many lines in a possibly different chart. The first isotopy
can be made uniformly as small as desired. -/
theorem OnChartLines.realise_target (hm : 4 ≤ m) {b : P → X} (hb : OnChartLines m b)
    {e : V → X} (he : IsOpenEmbedding e) {a : P → V} (ha : Continuous a)
    (ha' : ∀ x, e (a x) = b x) {f : V → V} (hf : ChartTarget f)
    {ε σ : ℝ} (hε : 0 < ε) (hσ : 0 < σ) :
    ∃ H Q : Isotopy X, (∀ t y, y ∉ range e → H.map t y = y) ∧
      (∀ t y, dist (H.map t y) y < σ) ∧ (∀ t y, y ∉ e '' ball 0 1 → Q.map t y = y) ∧
      ∀ x, dist (Q.map 1 (H.map 1 (b x))) (e (f (a x))) < ε := by
  have : NeZero m := ⟨by omega⟩
  have hsub : range b ⊆ range e := range_subset_iff.mpr fun x ↦ ⟨a x, ha' x⟩
  obtain ⟨δ, hδ, hd⟩ := hb.approximate_nearby hm he.isOpen_range hsub hσ
  have hτ : 0 < ε / 3 := by positivity
  obtain ⟨r, hr, hr'⟩ := uniform_near_compact (isCompact_range ha) he.continuous hδ
  obtain ⟨s, hs, hs'⟩ := uniform_near_compact (isCompact_range ha)
    (he.continuous.comp hf.1) hτ
  obtain ⟨p, hp, hG, hn⟩ := hb.approximate ha (lt_min hr hs)
  obtain ⟨Q, hQ, hQ'⟩ := realise_graph_target hm he hp hG hf hτ
  obtain ⟨η, hη, hu⟩ := uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous (Q.map 1).continuous) _ hτ
  have hl (x) : dist (e (p x)) (b x) < δ := by
    rw [← ha' x]
    exact hr' (a x) (mem_range_self x) _ (lt_min_iff.mp (hn x)).1
  obtain ⟨H, hH, hH', hm⟩ := hd (e ∘ p) (he.continuous.comp hp) hl η hη
  refine ⟨H, Q, hH', hH, hQ, fun x ↦ ?_⟩
  have h₁ := hu (hm x)
  have h₂ : dist (e (f (p x))) (e (f (a x))) < ε / 3 :=
    hs' (a x) (mem_range_self x) _ (lt_min_iff.mp (hn x)).2
  exact ((dist_triangle _ _ _).trans
    (add_le_add (dist_triangle _ _ _) le_rfl)).trans_lt
      ((add_lt_add (add_lt_add h₁ (hQ' x)) h₂).trans_eq (by ring))

end TopologyByExample.FixedPointIndex
