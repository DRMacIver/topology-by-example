/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.CommonRanges
public import TopologyByExample.Theorems.PlanarLipschitz.CommonIsometric
import Mathlib.Topology.MetricSpace.Lipschitz

/-!
# Detecting a common fixed point by two-fold compositions

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {X ι : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    {e : X → ℂ} {F : ι → X → X}

/-- For commuting nonexpansive maps of a compact subset of the plane,
a common fixed point exists exactly when each individual map and
each composition of two members has a fixed point. -/
theorem simultaneous_iff (he : Isometry e) (hc : ∀ i j, Function.Commute (F i) (F j))
    (hd : ∀ i x y, dist (F i x) (F i y) ≤ dist x y) :
    (∃ x, ∀ i, F i x = x) ↔
      (∀ i, ∃ x, F i x = x) ∧ (∀ i j, ∃ x, F i (F j x) = x) := by
  constructor
  · rintro ⟨x, hx⟩
    exact ⟨fun i ↦ ⟨x, hx i⟩, fun i j ↦ ⟨x, by rw [hx j, hx i]⟩⟩
  rintro ⟨hp, hq⟩
  have hf (i) : Continuous (F i) := by
    refine LipschitzWith.continuous (K := 1) (LipschitzWith.of_dist_le_mul ?_)
    exact fun x y ↦ by simpa using hd i x y
  have ha : (commonRanges F).Nonempty := by
    obtain ⟨x, -, hx⟩ := commonRanges_meets hf hc isCompact_univ univ_nonempty
      (fun _ _ _ ↦ mem_univ _)
    exact ⟨x, hx⟩
  have hcomp (i j k) : Function.Commute (F i ∘ F j) (F k) := by
    intro x
    simp only [Function.comp_apply, hc j k x, hc i k (F j x)]
  obtain ⟨x, -, hx⟩ := common_on_isometric_set he ha
    (fun i ↦ maps_commonRanges (hc i))
    (fun i _ hx _ hy ↦ dist_commonRanges hd i hx hy) hc
    (fun i ↦ fixed_in_commonRanges hf hc (hf i) (hc i) (hp i))
    (fun i j ↦ fixed_in_commonRanges hf hc ((hf i).comp (hf j)) (hcomp i j) (hq i j))
  exact ⟨x, hx⟩

/-- Pairwise intersection of fixed sets suffices on any nonempty
compact subset of the Euclidean plane. -/
theorem simultaneous_of_pairs (he : Isometry e)
    (hc : ∀ i j, Function.Commute (F i) (F j))
    (hd : ∀ i x y, dist (F i x) (F i y) ≤ dist x y)
    (hp : ∀ i j, ∃ x, F i x = x ∧ F j x = x) :
    ∃ x, ∀ i, F i x = x := by
  refine (simultaneous_iff he hc hd).mpr ⟨fun i ↦ ?_, fun i j ↦ ?_⟩
  · obtain ⟨x, hx, -⟩ := hp i i
    exact ⟨x, hx⟩
  obtain ⟨x, hx, hy⟩ := hp i j
  exact ⟨x, by rw [hy, hx]⟩

end TopologyByExample.PlanarLipschitz
