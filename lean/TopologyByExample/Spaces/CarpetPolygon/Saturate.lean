/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPolygon.Bypass
public import TopologyByExample.Spaces.CarpetPolygon.Fill
public import TopologyByExample.Spaces.CarpetMotions.Charts
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Tactic.Linarith

/-!
# Saturating the part of a perforated square in a small box

The part of the domain in any closed square box can be saturated by a motion
supported in the box dilated by a factor of six. The constant is independent of
the number and placement of the holes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPolygon

open Metric CarpetPlane

variable {W D E : Square} {I J : Set Square} {x : P}

open OpenApproximation CarpetMotions

namespace Configuration

variable (H : Configuration W I) (hf : I.Finite)

include H hf

theorem charts (hx : x ∈ domain W I) : Chart (domain W I) x := by
  by_cases h : x ∈ W.hole
  · by_cases hd : ∃ D ∈ I, x ∈ D.disk
    · obtain ⟨D, hD, hxD⟩ := hd
      have hr : x ∈ D.rim := by rw [← D.disk_sdiff]; exact ⟨hxD, hx.2 D hD⟩
      refine inner_chart D.positive hr ?_
      filter_upwards [H.near_inner hf hD hr] with z hz
      exact hz.trans (not_lt (a := dist z D.c) (b := D.r))
    · exact interior_chart ((interiors hf).mpr ⟨h, fun D hD h' ↦ hd ⟨D, hD, h'⟩⟩)
  have hr : x ∈ W.rim := by rw [← W.disk_sdiff]; exact ⟨hx.1, h⟩
  exact (outer_edge W.positive hr (H.near_outer hf hr)).chart

theorem tangent_saturation {U : Set P} (hu : IsOpen U) (hs : W.rim ⊆ U) :
    ∃ D : Motion changes (domain W I), D.Within U ∧ ∀ x ∈ W.rim, D.value x = W.rim := by
  let hb := compact_domain W I
  let M := tangent hb W.rim U
  have hl : M.Local W.rim := edge_local hb H.outer
    (fun _ hx ↦ outer_edge W.positive hx (H.near_outer hf hx)) hu hs
  obtain ⟨D, hd, hv⟩ := M.saturate hl W.compact_rim Subset.rfl H.outer
    (fun _ hx _ hy ↦ M.reach hl W.preconnected Subset.rfl hx hy)
  exact ⟨D, hd.1, fun _ hx ↦ Subset.antisymm (hd.2 _ (H.outer hx) hx) (hv _ hx)⟩

private theorem local_transfer {c : P} {r : ℝ} (hr : 0 < r) {p : P → Prop}
    (hl : Local (domain W I ∩ ball c (6 * r)) p) {y : P}
    (hx : x ∈ domain W I ∩ closedBall c r) (hy : y ∈ domain W I ∩ closedBall c r) :
    p x ↔ p y := by
  let S := W.disk ∩ closedBall c r
  have hc : IsPreconnected S :=
    ((convex_closedBall _ _).inter (convex_closedBall _ _)).isPreconnected
  refine H.fill hf hc inter_subset_left (hl.mono ?_) ?_
    ⟨hx.1, hx.1.1, hx.2⟩ ⟨hy.1, hy.1.1, hy.2⟩
  · exact fun _ hz ↦ ⟨hz.1, closedBall_subset_ball (by linarith : r < 6 * r) hz.2.2⟩
  · intro D hD a ha ha' b hb hb'
    obtain ⟨K, hk, hka, hkb, hkr, hd⟩ := Square.bypass ha hb
    have h₁ : dist a c ≤ r := ha'.2
    have h₂ : dist b c ≤ r := hb'.2
    have h₃ : dist a b ≤ 2 * r := by
      linarith [dist_triangle a c b, dist_comm b c]
    refine (hl.mono ?_).transfer hk hka hkb
    intro z hz
    exact ⟨H.inner hD (hkr hz), mem_ball.mpr (by
      linarith [hd _ hz, dist_triangle z a c])⟩

/-- All pairs from the domain inside a closed box can be related at once, while
confining every motion to the sixfold enlargement. -/
theorem patch (c : P) {r : ℝ} (hr : 0 < r) :
    ∃ D : Motion changes (domain W I), D.Within (ball c (6 * r)) ∧
      ∀ x ∈ domain W I ∩ closedBall c r, domain W I ∩ closedBall c r ⊆ D.value x := by
  let hb := compact_domain W I
  let M := Motion.supported hb changes (ball c (6 * r))
  have hl : M.Local (domain W I ∩ ball c (6 * r)) :=
    chart_local hb (fun _ hx ↦ H.charts hf hx) isOpen_ball
  have hs : domain W I ∩ closedBall c r ⊆ domain W I ∩ ball c (6 * r) :=
    inter_subset_inter_right _ (closedBall_subset_ball (by linarith))
  apply M.saturate hl (hb.inter_right isClosed_closedBall) hs inter_subset_left
  intro x hx y hy
  have h : Local (domain W I ∩ ball c (6 * r)) (M.Can x) := by
    intro a ha
    obtain ⟨U, D, hu, hu', hd, hD⟩ := hl a ha
    filter_upwards [hu.mem_nhds hu'] with b hb'
    intro hb''
    constructor
    · rintro ⟨E, he, he'⟩
      exact ⟨_, M.comp he hd, a, he', hD _ hu' ha _ hb' hb''⟩
    · rintro ⟨E, he, he'⟩
      exact ⟨_, M.comp he hd, b, he', hD _ hb' hb'' _ hu' ha⟩
  exact (H.local_transfer hf hr h hx hy).mp ⟨_, M.initial, rfl⟩

theorem full :
    ∃ D : Motion changes (domain W I), ∀ x ∈ domain W I, D.value x = domain W I := by
  obtain ⟨D, _, hd⟩ := H.patch hf W.c W.positive
  have h : domain W I ∩ closedBall W.c W.r = domain W I :=
    inter_eq_self_of_subset_left subset_disk
  rw [h] at hd
  exact ⟨D, fun x hx ↦ Subset.antisymm (D.subset x hx) (hd x hx)⟩

end Configuration

end TopologyByExample.CarpetPolygon
