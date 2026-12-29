/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointGermTransport
public import TopologyByExample.Theorems.FixedPointCompactExtension
public import TopologyByExample.Theorems.FixedPointCancellation.Move
import TopologyByExample.Theorems.FixedPointAlexander
import Mathlib.Topology.OpenPartialHomeomorph.Continuity

/-!
# Controlling a change in a chart and in the ambient metric

A motion supported in a compact part of an open chart can be measured in
either metric. In both directions keep the support inside the assigned
open region.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Metric Topology

namespace TopologyByExample.FixedPointIndex.Stations
open Cancellation

variable {X V : Type} [MetricSpace X] [NormedAddCommGroup V] {e : V → X} {ε : ℝ}

/-- Realise small coordinate corrections in the ambient space. -/
theorem lift_control [NormedSpace ℝ V] [ProperSpace V] [TietzeExtension.{0, 0} V]
    (he : IsOpenEmbedding e) {K : Set V} (hk : IsCompact K) (hε : 0 < ε) :
    ∃ δ > 0, ∀ L : V ≃ₜ V, Inside L K → (∀ v, dist (L v) v < δ) →
      ∃ G : X ≃ₜ X, Inside G (e '' K) ∧ (∀ w, dist (G w) w < ε) ∧
        ∀ v, G (e v) = e (L v) := by
  obtain ⟨r, hr, hs⟩ := hk.isBounded.subset_ball_lt 0 0
  obtain ⟨δ, hd, hl⟩ := extend_small_isotopy he (isCompact_closedBall (0 : V) r) hε
  refine ⟨δ, hd, fun L hL hdist ↦ ?_⟩
  obtain ⟨F, hf, heq, hc⟩ := Isotopy.alexander_controlled (φ := L) (p := 0) hr
    (fun _ hx ↦ (hL.mono hs).fix hx)
  obtain ⟨H, hH, hm, ht⟩ := hl F
    (fun t z hz ↦ hf _ _ (fun h ↦ hz (ball_subset_closedBall h))) (hc _ hdist)
  have h (v) : H.map 1 (e v) = e (L v) := (ht 1 v).trans (by rw [heq])
  refine ⟨H.map 1, ⟨_, Subset.rfl, hk.image he.continuous, ?_⟩, hm 1, h⟩
  intro w hw
  by_cases hy : w ∈ range e
  · obtain ⟨v, rfl⟩ := hy
    rw [h, hL.fix (fun h ↦ hw (mem_image_of_mem e h))]
  exact hH 1 _ (fun h ↦ hy (image_subset_range _ _ h))

/-- Restrict a small ambient correction supported in a compact part of
a chart, with prescribed error in the chart coordinates. -/
theorem restrict_control (he : IsOpenEmbedding e) {B : Set X} {U : Set V}
    (hb : IsCompact B) (hs : B ⊆ e '' U) (hε : 0 < ε) :
    ∃ δ > 0, ∀ G : X ≃ₜ X, Inside G B → (∀ z, dist (G z) z < δ) →
      ∃ L : V ≃ₜ V, Inside L U ∧ (∀ v, dist (L v) v < ε) ∧
        ∀ v, G (e v) = e (L v) := by
  let a := he.toOpenPartialHomeomorph e
  have hsub : B ⊆ range e := hs.trans (image_subset_range ..)
  have h₀ (v : V) : a.symm (e v) = v := a.left_inv (mem_univ _)
  have h₁ : B ⊆ a.target := by
    intro z hz
    obtain ⟨v, rfl⟩ := hsub hz
    exact a.map_source (mem_univ _)
  obtain ⟨δ, hd, hm⟩ := Metric.uniformContinuousOn_iff.mp
    (hb.uniformContinuousOn_of_continuous (a.symm.continuousOn.mono h₁)) ε hε
  refine ⟨δ, hd, fun G hg hdist ↦ ?_⟩
  obtain ⟨L, -, hl⟩ := restrict_to_chart (h := G) he hb hsub (fun _ hx ↦ hg.fix hx)
  have hf (v) (hv : v ∉ e ⁻¹' B) : L v = v := he.injective ((hl _).trans (hg.fix hv))
  have hu : e ⁻¹' B ⊆ U := by
    intro v hv
    obtain ⟨w, hw, hw'⟩ := hs hv
    exact he.injective hw' ▸ hw
  refine ⟨L, ⟨_, hu, he.isEmbedding.isInducing.isCompact_preimage' hb hsub, hf⟩,
    fun v ↦ ?_, fun v ↦ (hl v).symm⟩
  by_cases hv : e v ∈ B
  · have hm' := hm _ (hg.maps hv) _ hv (hdist _)
    rwa [← hl, h₀, h₀] at hm'
  rwa [hf _ hv, dist_self]

end TopologyByExample.FixedPointIndex.Stations
