/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanelContact.Guide
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Ring

/-!
# Completing the slide at every contact parameter

Move all the way to the upper edge above the closed set of
contact parameters. Taper this change to zero so that the first
motion is supported in the free neighbourhood and the remaining
strip misses the source.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

open Crossing

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] {e : V → X} {a b : ℝ}
  {l r : ℝ → ℝ} {C O B U : Set X} {f : X ≃ₜ X}

namespace Clear

variable (H : Clear f O C B e a b l r)

include H

private theorem choose_weight (hu : IsOpen U) (hs : guides e a b l r C ⊆ U) :
    ∃ θ : C(ℝ, ℝ), (∀ s, θ s ∈ Icc (0 : ℝ) 1) ∧
      (∀ s ∈ hits e a b l r C, θ s = 1) ∧
      ∀ s ∈ Icc a b, θ s ≠ 0 → guide e l s (r s) ⊆ U := by
  obtain ⟨L, R, hL, hR, hle, hl, hr, _⟩ := H.heights.extend
  let W := {s : ℝ | guide e L s (R s) ⊆ U}
  have hw : IsOpen W := by
    have hco : Continuous fun s : ℝ ↦ (s, (0 : ℝ), (0 : ℝ)) := by fun_prop
    have ho := (intervals_open hL hR hle (hu.preimage H.chart.continuous)).preimage hco
    simpa [W, guide, image_subset_iff, subset_def] using ho
  have hsub : hits e a b l r C ⊆ W := by
    rintro s ht _ ⟨z, hz, rfl⟩
    rw [hl ht.1, hr ht.1] at hz
    exact hs ⟨s, ht, z, hz, rfl⟩
  obtain ⟨θ, h₀, h₁, hθ⟩ := exists_continuous_zero_one_of_isClosed hw.isClosed_compl
    H.compact_hits.isClosed (disjoint_left.mpr fun _ hn hx ↦ hn (hsub hx))
  refine ⟨θ, hθ, fun _ ht ↦ h₁ ht, fun s ht he ↦ ?_⟩
  have hW : s ∈ W := by_contradiction fun hn ↦ he (h₀ hn)
  change guide e L s (R s) ⊆ U at hW
  simpa only [guide, hl ht, hr ht] using hW

/-- Split off an initial motion in `U`, leaving the residual strip
entirely disjoint from `C`. -/
theorem middle (hu : IsOpen U) (hs : guides e a b l r C ⊆ U) :
    ∃ m : ℝ → ℝ, Heights a b l m ∧ Heights a b m r ∧
      (∀ s ∈ Icc a b, l s < m s → guide e l s (m s) ⊆ U) ∧
      Disjoint (strip e a b m r) C := by
  obtain ⟨θ, hb, hθ, hsub⟩ := H.choose_weight hu hs
  let m (s : ℝ) := l s + θ s * (r s - l s)
  have hm : ContinuousOn m (Icc a b) := H.heights.lower.add
    (θ.continuous.continuousOn.mul (H.heights.upper.sub H.heights.lower))
  have hv (s) (ht : s ∈ Icc a b) : m s ∈ Icc (l s) (r s) := by
    rw [← height_range (H.heights.order s ht)]
    exact ⟨θ s, hb s, by unfold m; ring⟩
  have hm₀ : l a = m a := by simp [m, H.heights.left]
  have hm₁ : l b = m b := by simp [m, H.heights.right]
  refine ⟨m, ⟨H.heights.le, H.heights.lower, hm, fun s ht ↦ (hv s ht).1, hm₀, hm₁⟩,
    ⟨H.heights.le, hm, H.heights.upper, fun s ht ↦ (hv s ht).2,
      hm₀.symm.trans H.heights.left, hm₁.symm.trans H.heights.right⟩, ?_, ?_⟩
  · rintro s ht hlt _ ⟨z, hz, rfl⟩
    have he : θ s ≠ 0 := fun h ↦ hlt.ne (by simp [m, h])
    exact hsub s ht he ⟨z, ⟨hz.1, hz.2.trans (hv s ht).2⟩, rfl⟩
  apply disjoint_left.mpr
  rintro _ ⟨s, ht, z, hz, rfl⟩ hc
  have h : s ∈ hits e a b l r C :=
    ⟨ht, z, ⟨(hv s ht).1.trans hz.1, hz.2⟩, hc⟩
  have he : m s = r s := by simp [m, hθ s h]
  have hz' : z = r s := le_antisymm hz.2 (he.symm.trans_le hz.1)
  exact H.upper s ht (hz' ▸ hc)

end Clear

end TopologyByExample.FixedPointIndex.PanelContact
