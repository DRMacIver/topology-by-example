/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFineSquares
public import TopologyByExample.Theorems.FixedPointAlexander
import TopologyByExample.Theorems.FixedPointSquareTargets
import TopologyByExample.Theorems.FixedPointBoxCompression
import TopologyByExample.Theorems.FixedPointDense
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Avoiding prescribed first coordinates in a square

Subdivide a compact set into pieces so small that the prescribed
coordinate has small oscillation. Move their centres simultaneously
away from the forbidden values. Precede the motion by compressions
of the pieces towards their centres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

local notation "D" => (Fin 2 → ℝ)
variable {K U : Set D} {p : D} {r : ℝ}

private theorem square_compression (hr : 0 < r) (hk : IsCompact K)
    (hs : K ⊆ ball p r) (ho : IsOpen U) (hp : p ∈ U) :
    ∃ φ : D ≃ₜ D, (∀ x, x ∉ ball p r → φ x = x) ∧ MapsTo φ K U := by
  obtain ⟨e, he, h₀, h⟩ := unit_chart_box IsOpenEmbedding.id p hr
  rw [image_id] at h
  rw [← h] at hs ⊢
  exact compress_chart_compact he hk hs ho (h₀.symm ▸ hp)

/-- Change a planar compactum in a square to avoid a prescribed
first coordinate at every point. -/
theorem FineSquares.avoid_in_square (hg : FineSquares K) (hk : IsCompact K)
    (hr : 0 < r) (hs : K ⊆ ball p r) {b : D → ℝ} (hb : Continuous b) :
    ∃ H ∈ Isotopy.supportedIn (ball p r), ∀ x ∈ K, H.map 1 x 0 ≠ b x := by
  obtain ⟨δ, hδ, hnear⟩ := Metric.uniformContinuousOn_iff.mp
    ((isCompact_closedBall p r).uniformContinuousOn_of_continuous hb.continuousOn)
    _ (half_pos hr)
  obtain ⟨a, ha, ha', S, hf, hd, hc, hw⟩ := hg.inside hk hk Subset.rfl isOpen_ball hs hδ
  have hS : S ⊆ ball p r := fun q hq ↦ (hw q hq).1 (mem_closedBall_self ha.le)
  obtain ⟨φ, hφ, ht⟩ := place_in_square hr hf hS b
  let V (q : D) := {x | r / 2 < |φ x 0 - b q|}
  have hv (q) : IsOpen (V q) :=
    isOpen_lt continuous_const (((continuous_apply _).comp φ.continuous).sub continuous_const).abs
  have hcomp (q : S) : ∃ ψ : D ≃ₜ D, (∀ x, x ∉ ball q.val a → ψ x = x) ∧
      MapsTo ψ (K ∩ ball q.val a) (V q) :=
    square_compression ha (hw _ q.property).2 inter_subset_right (hv q) (ht q q.property)
  let := hf.fintype
  choose ψ hψ hm using hcomp
  have hdis (i j : S) (hij : i ≠ j) : Disjoint (ball i.val a) (ball j.val a) :=
    hd i.property j.property (fun h ↦ hij (Subtype.ext h))
  obtain ⟨g, h₀, h₁⟩ := combine_supported hdis hψ Finset.univ
  have hout (x) (hx : x ∉ ball p r) : (g.trans φ) x = x := by
    have heq := h₀ x (fun i _ hi ↦ hx ((hw _ i.property).1 (ball_subset_closedBall hi)))
    exact (congrArg φ heq).trans (hφ x hx)
  obtain ⟨H, hH, he⟩ := Isotopy.alexander hr hout
  refine ⟨H, hH, fun x hx ↦ ?_⟩
  obtain ⟨q, hq, hxq⟩ := hc x hx
  have hlt := hnear x (ball_subset_closedBall (hs hx)) q
    (ball_subset_closedBall (hS hq)) ((mem_ball.mp hxq).trans ha')
  have hgt : r / 2 < |φ (g x) 0 - b q| := by
    rw [h₁ ⟨q, hq⟩ (Finset.mem_univ _) x hxq]
    exact hm ⟨q, hq⟩ ⟨hx, hxq⟩
  rw [he]
  intro heq
  change φ (g x) 0 = b x at heq
  rw [heq] at hgt
  rw [Real.dist_eq] at hlt
  exact hgt.not_ge hlt.le

end TopologyByExample.FixedPointIndex
