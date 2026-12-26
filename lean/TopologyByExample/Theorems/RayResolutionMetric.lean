/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionLifts
import all TopologyByExample.Theorems.RayResolutionLifts
import TopologyByExample.Theorems.ControlledExtension
import Mathlib.Tactic.Linarith

/-!
# Relative lifts to the rays of arbitrary posets

When infinitely many rays may lie above a point, continuity of each height
separately gives no common upper bound near that point. On a metric domain
a controlled extension supplies the required simultaneous estimate. The
result applies to posets of every cardinality and height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RayResolution

open Space

variable {P : Type*} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]

section Metric

variable {Z : Type*} [MetricSpace Z] {A : Set Z} {g : Z → P} {v : Z → Space P}

private theorem controlled_height (ha : IsClosed A) (hg : Continuous g)
    (hv : ContinuousOn v A) (he : ∀ z ∈ A, (v z).label = g z) (q : P) :
    ∃ u : Z → ℝ, Continuous u ∧ (∀ z ∈ A, g z = q → u z = (v z).height) ∧
      (∀ z, g z = q → 0 < u z) ∧
      ∀ x, g x < q → ∀ y r, 0 < r →
        (∀ a ∈ A, dist a x ≤ 4 * dist y x → g a = q → (v a).height < r) →
        u y < r + dist y x := by
  obtain ⟨w, hw, hA, hD, hp⟩ := lift_coord ha hg hv he q
  let S := (A ∩ g ⁻¹' Iic q) ∪ g ⁻¹' Iio q
  have hs : IsClosed S := (ha.inter
    ((Topology.IsUpperSet.isClosed_iff_isLower.mpr (IsLowerSet.Iic q)).preimage hg)).union
      ((Topology.IsUpperSet.isClosed_iff_isLower.mpr (IsLowerSet.Iio q)).preimage hg)
  have hn (a : Z) (h : a ∈ S) : 0 ≤ w a := by
    have hle : g a ≤ q := h.elim (fun h ↦ h.2) (fun h ↦ (show g a < q from h).le)
    rcases eq_or_lt_of_le hle with heq | hlt
    · exact (hp a heq).le
    exact (hD a hlt).ge
  obtain ⟨u, hu, huw, hpos, hb⟩ := exists_controlled_extension_pos hs hw.continuousOn hn
  refine ⟨u, hu, ?_, ?_, ?_⟩
  · intro z hz hzq
    exact (huw (show z ∈ S from .inl ⟨hz, hzq.le⟩)).trans (hA z hz hzq)
  · intro z hz
    by_cases h : z ∈ S
    · rw [huw h]
      exact hp z hz
    exact hpos z h
  intro x hx y r hr h
  refine hb x (.inr hx) y r fun a ha' hd ↦ ?_
  rcases ha' with ⟨haA, hle⟩ | hlt
  · rcases eq_or_lt_of_le (show g a ≤ q from hle) with heq | hlt
    · rw [hA a haA heq]
      exact h a haA hd heq
    rwa [hD a hlt]
  rwa [hD a hlt]

omit [TopologicalSpace P] [Topology.IsUpperSet P] in
private theorem nearby_prescribed_heights (ha : IsClosed A) (hv : ContinuousOn v A)
    (he : ∀ z ∈ A, (v z).label = g z) (x : Z) {r : ℝ} (hr : 0 < r) :
    ∃ δ > 0, ∀ a ∈ A, dist a x < δ → g x < g a → (v a).height < r := by
  by_cases hx : x ∈ A
  · have ho : IsOpen (region (g x) univ r) := isOpen_region isOpen_univ hr
    have hm : v x ∈ region (g x) univ r := .inl ⟨he x hx, mem_univ _⟩
    obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhdsWithin_iff.mp ((hv x hx) (ho.mem_nhds hm))
    refine ⟨δ, hδ, fun a ha' had hlt ↦ ?_⟩
    have h : v a ∈ region (g x) univ r := hd ⟨had, ha'⟩
    exact (h.resolve_left fun h ↦ hlt.ne (h.1.symm.trans (he a ha'))).2
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp (ha.isOpen_compl.mem_nhds hx)
  exact ⟨δ, hδ, fun _ ha' had ↦ (hd had ha').elim⟩

/-- The projection from the rays of any poset has the relative lifting
property for maps from metric spaces and prescribed lifts on closed sets. -/
theorem relative_lift_metric (ha : IsClosed A) (hg : Continuous g)
    (hv : ContinuousOn v A) (he : ∀ z ∈ A, (v z).label = g z) :
    ∃ u : Z → Space P, Continuous u ∧ (∀ z, (u z).label = g z) ∧ EqOn u v A := by
  choose w hw hwA hp hb using controlled_height ha hg hv he
  let u (z : Z) : Space P := ⟨g z, w (g z) z, hp _ z rfl⟩
  refine ⟨u, ?_, fun _ ↦ rfl, fun z hz ↦ Space.ext (he z hz).symm (hwA _ z hz rfl)⟩
  rw [continuous_iff_continuousAt]
  intro x
  rw [ContinuousAt, tendsto_nhds]
  intro U ho hx
  obtain ⟨V, d, hV, hm, hd, hs⟩ := isOpen_iff.mp ho (u x) hx
  obtain ⟨δ, hδ, hr⟩ := nearby_prescribed_heights ha hv he x (half_pos hd)
  have hcone : IsOpen (Ici (g x)) :=
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici _)
  filter_upwards [(hcone.preimage hg).mem_nhds (x := x) le_rfl,
    (hV.preimage (hw (g x))).mem_nhds (x := x) hm,
    Metric.ball_mem_nhds x (show 0 < δ / 4 by linarith),
    Metric.ball_mem_nhds x (half_pos hd)] with y hxy hy hyδ hyd
  apply hs
  rcases eq_or_lt_of_le (show g x ≤ g y from hxy) with h | h
  · exact .inl ⟨h.symm, show w (g y) y ∈ V from h ▸ (show w (g x) y ∈ V from hy)⟩
  refine .inr ⟨h, ?_⟩
  have hbound : w (g y) y < d / 2 + dist y x := by
    apply hb (g y) x h y _ (half_pos hd)
    intro a ha' had hag
    exact hr a ha' (by linarith [Metric.mem_ball.mp hyδ]) (hag.symm ▸ h)
  exact hbound.trans (by linarith [Metric.mem_ball.mp hyd])

end Metric

/-- Relative lifting on metrizable pairs holds without any finiteness
assumption on the poset. -/
theorem lifts_metrizable : LiftsMetrizablePairs (projection (P := P)) := by
  intro Z _ _ A ha g hg v hv he
  let := metrizableSpaceMetric Z
  exact relative_lift_metric ha hg hv he

end TopologyByExample.RayResolution
