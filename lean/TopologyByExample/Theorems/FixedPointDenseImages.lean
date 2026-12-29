/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSupportedSpace
public import TopologyByExample.Theorems.FixedPointMatchingLimit
public import TopologyByExample.Theorems.FixedPointNearbyChart
import Mathlib.Topology.UniformSpace.CompactConvergence

/-!
# Local density of ambient motions on a compactum in chart lines

From any given isotopy, vary the endpoint values on the compactum.
Small changes in these values are approximable to arbitrary accuracy
by small changes of the isotopy in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Metric Set Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X P : Type} [MetricSpace X] [CompactSpace X]
  [TopologicalSpace P] [CompactSpace P]

/-- The endpoint of the isotopy applied to a given parametrisation. -/
@[expose] def Isotopy.endOn (O : Set X) (b : C(P, X)) (F : Isotopy.supportedIn O) :
    C(P, X) := ⟨F.val.map 1 ∘ b, (F.val.map 1).continuous.comp b.continuous⟩

omit [CompactSpace P] in
theorem Isotopy.continuous_endOn (O : Set X) (b : C(P, X)) : Continuous (endOn O b) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  exact (isometry_evaluations.continuous.comp
    (continuous_subtypeVal.comp continuous_fst)).fst.eval
      (continuous_const.prodMk (b.continuous.comp continuous_snd))

/-- Endpoint evaluation on an embedding in chart lines has locally
dense images in the space of continuous maps. -/
theorem OnChartLines.denseNearImages (hm : 4 ≤ m)
    {b : C(P, X)} (hb : OnChartLines m b) {O : Set X} (ho : IsOpen O)
    (hs : range b ⊆ O) : DenseNearImages (Isotopy.endOn O b) := by
  intro F r hr
  obtain ⟨σ, hσ, hsmall⟩ := F.val.postcompose_small hr
  have hF := hb.move (F.val.map 1)
  have hs' : range (F.val.map 1 ∘ b) ⊆ O := range_subset_iff.mpr fun x ↦
    Isotopy.mapsTo_supportedIn F.property 1 (hs (mem_range_self x))
  obtain ⟨δ, hδ, hd⟩ := hF.approximate_nearby hm ho hs' hσ
  refine Metric.mem_nhds_iff.mpr ⟨δ, hδ, fun g hg ↦ ?_⟩
  have hnear := (ContinuousMap.dist_lt_iff hδ).mp (mem_ball.mp hg)
  apply Metric.mem_closure_iff.mpr
  intro τ hτ
  obtain ⟨H, hh, hfix, he⟩ := hd g g.continuous hnear τ hτ
  let G : Isotopy.supportedIn O :=
    ⟨F.val.trans H, Isotopy.trans_mem_supportedIn F.property hfix⟩
  refine ⟨Isotopy.endOn O b G, mem_image_of_mem _ (show G ∈ ball F r from hsmall H hh), ?_⟩
  rw [dist_comm]
  exact (ContinuousMap.dist_lt_iff hτ).mpr he

end TopologyByExample.FixedPointIndex
