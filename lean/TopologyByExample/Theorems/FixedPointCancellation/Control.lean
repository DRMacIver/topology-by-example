/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Move
public import Mathlib.Topology.MetricSpace.Thickening

/-!
# Support and zero-set control

For an approximation fixed wherever its target already agrees with
the identity, only the closure of the moving set must be separated
from the closed set to be avoided.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X : Type*} [MetricSpace X] {K O S : Set X}

/-- Shrink the allowed support to have a compact buffer. -/
theorem compact_buffer [ProperSpace X] (hk : IsCompact K) (ho : IsOpen O) (h : K ⊆ O) :
    ∃ U, IsOpen U ∧ K ⊆ U ∧ ∀ g : X ≃ₜ X, (∀ x ∉ U, g x = x) → Inside g O := by
  obtain ⟨δ, hδ, hδ'⟩ := hk.exists_cthickening_subset_open ho h
  refine ⟨thickening δ K, isOpen_thickening, self_subset_thickening hδ _, fun g hg ↦ ?_⟩
  exact ⟨_, hδ', hk.cthickening, fun x hx ↦ hg x
    (fun h ↦ hx (thickening_subset_cthickening δ K h))⟩

/-- Perturbing an almost disjoint map, keeping all stationary points fixed. -/
theorem stationary_control (hk : IsCompact K) {f : X → X} (hf : ContinuousOn f K)
    (ho : IsOpen O) (hout : ∀ x ∈ K, f x ∉ O → x ∈ S)
    (hs : ∀ x ∈ S, ∀ᶠ y in 𝓝[K] x, f y = y) :
    ∃ ε > 0, ∀ g : X → X, (∀ x ∈ K, f x = x → g x = x) →
      (∀ x ∈ K, dist (g x) (f x) < ε) → ∀ x ∈ K, g x ∉ O → x ∈ S := by
  let C := K ∩ closure {x | f x ≠ x ∧ x ∈ K}
  have hc : IsCompact C := hk.inter_right isClosed_closure
  have hsub : C ⊆ K := inter_subset_left
  have h : f '' C ⊆ O := by
    rintro _ ⟨x, hx, rfl⟩
    by_contra h'
    have hne : ∃ᶠ y in 𝓝[K] x, f y ≠ y :=
      frequently_nhdsWithin_iff.mpr (mem_closure_iff_frequently.mp hx.2)
    exact hne (by simpa using hs x (hout x hx.1 h'))
  obtain ⟨ε, hε, hu⟩ :=
    (hc.image_of_continuousOn (hf.mono hsub)).exists_cthickening_subset_open ho h
  refine ⟨ε, hε, fun g hg hd x hx h' ↦ ?_⟩
  by_cases he : f x = x
  · exact hout x hx (by rwa [he, ← hg x hx he])
  exact (h' (hu (mem_cthickening_of_dist_le _ _ _ _
    (mem_image_of_mem _ (show x ∈ C from ⟨hx, subset_closure ⟨he, hx⟩⟩))
    (hd x hx).le))).elim

end TopologyByExample.FixedPointIndex.Cancellation
