/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Preparation.Raise

/-!
# A graph supported away from all fixed points

A single vertical motion lifts the middle part of the axis.
The same choice of width keeps the full strip inside the chart
patch and protects the fixed set under postcomposition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation

open Crossing

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] {e : V → X} {f : X ≃ₜ X} {U O : Set X} {a b : ℝ}

/-- Lift the axis to a shallow graph by a supported postcomposition. -/
theorem lift_tent (he : IsOpenEmbedding e) (hu : IsOpen U) (hs : U ⊆ O)
    (ha : ∀ s ∈ Icc a b, e (s, 0) ∈ U) (hf : ∀ x ∈ U, f x ≠ x)
    (hc : ∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O) :
    ∃ (R : Isotopy X) (l : ℝ → ℝ), Supported R U ∧
      (∀ x, R.map 1 (f x) = x ↔ f x = x) ∧ (∀ s, R.map 1 (e (s, 0)) = e (s, 0, l s)) ∧
      Continuous l ∧ (∀ s ∉ Ioo a b, l s = 0) ∧ (∀ s ∈ Ioo a b, 0 < l s) ∧
      ∀ s ∈ Icc (0 : ℝ) 1, ∀ z ∈ Icc (0 : ℝ) (l s), e (s, 0, z) ∈ O := by
  obtain ⟨r, hr, hsub, h⟩ := free_sections he hu ha hf
  obtain ⟨l, J, hl, h₀, h₁, hb, hj, hJ, heq⟩ := raise_tent a b hr
  obtain ⟨R, hR, hfix, he'⟩ := h.lift he hsub hj hJ
  refine ⟨R, l, hR, hfix, fun s ↦ (he' _).trans (congrArg e (heq s)),
    hl, h₀, h₁, fun s ht z hz ↦ ?_⟩
  by_cases h' : s ∈ Ioo a b
  · apply hs
    apply hsub
    refine mem_image_of_mem _ ⟨Ioo_subset_Icc_self h', mem_closedBall_zero_iff.mpr ?_⟩
    rw [Prod.norm_def, norm_zero, Real.norm_of_nonneg hz.1]
    exact max_le hr.le (hz.2.trans (hb _))
  have hz' : z = 0 := (hz.2.trans_eq (h₀ s h')).antisymm hz.1
  subst z
  exact hc s ht

end TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation
