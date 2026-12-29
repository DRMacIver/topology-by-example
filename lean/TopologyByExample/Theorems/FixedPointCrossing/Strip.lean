/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCrossing.Width
import Mathlib.Topology.Order.Compact

/-!
# The closed region between two graphs

The two boundary heights are ordered and agree at the ends of a
compact interval. Clamping the parameter gives a global continuous
pair whose graphs differ only on the given interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Crossing

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} {e : V → X} {a b : ℝ} {l r : ℝ → ℝ}

/-- A closed strip in a chart. -/
def strip (e : V → X) (a b : ℝ) (l r : ℝ → ℝ) : Set X :=
  {x | ∃ s ∈ Icc a b, ∃ z ∈ Icc (l s) (r s), e (s, 0, z) = x}

/-- Ordered heights on a compact interval, agreeing at both ends. -/
structure Heights (a b : ℝ) (l r : ℝ → ℝ) : Prop where
  /-- A nonempty parameter interval. -/
  le : a ≤ b
  /-- Continuity of the starting height. -/
  lower : ContinuousOn l (Icc a b)
  /-- Continuity of the final height. -/
  upper : ContinuousOn r (Icc a b)
  /-- Each step is upwards or stationary. -/
  order : ∀ s ∈ Icc a b, l s ≤ r s
  /-- At the left endpoint no change is made. -/
  left : l a = r a
  /-- At the right endpoint no change is made. -/
  right : l b = r b

theorem Heights.extend (h : Heights a b l r) :
    ∃ L R : ℝ → ℝ, Continuous L ∧ Continuous R ∧ (∀ s, L s ≤ R s) ∧
      EqOn L l (Icc a b) ∧ EqOn R r (Icc a b) ∧ (∀ s, L s < R s → s ∈ Icc a b) ∧
      ∃ M, ∀ s, R s - L s ≤ M := by
  let p (s : ℝ) := min b (max a s)
  have hp : Continuous p := by unfold p; fun_prop
  have hmem (s) : p s ∈ Icc a b := ⟨le_min h.le (le_max_left _ _), min_le_left _ _⟩
  have hfix {s} (hs : s ∈ Icc a b) : p s = s := by
    unfold p
    rw [max_eq_right hs.1, min_eq_right hs.2]
  refine ⟨l ∘ p, r ∘ p, h.lower.comp_continuous hp hmem, h.upper.comp_continuous hp hmem,
    fun s ↦ h.order _ (hmem s), fun _ hs ↦ congrArg l (hfix hs),
    fun _ hs ↦ congrArg r (hfix hs), fun s hs ↦ ?_, ?_⟩
  · change l (p s) < r (p s) at hs
    constructor
    · exact le_of_not_gt fun hsa ↦ hs.ne (by
        rw [show p s = a by unfold p; rw [max_eq_left hsa.le, min_eq_right h.le]]
        exact h.left)
    exact le_of_not_gt fun hsb ↦ hs.ne (by
      rw [show p s = b by unfold p; exact min_eq_left (hsb.le.trans (le_max_right _ _))]
      exact h.right)
  obtain ⟨s, _, hs⟩ := isCompact_Icc.exists_isMaxOn ⟨a, le_rfl, h.le⟩
    (h.upper.sub h.lower)
  exact ⟨r s - l s, fun t ↦ hs (hmem t)⟩

/-- The strip before applying a chart. -/
theorem Heights.compact (h : Heights a b l r) : IsCompact (strip id a b l r) := by
  obtain ⟨L, R, hL, hR, _, hl, hr, -⟩ := h.extend
  let f (p : ℝ × ℝ) : V := (p.1, 0, (1 - p.2) * L p.1 + p.2 * R p.1)
  have hf : Continuous f := by unfold f; fun_prop
  suffices he : strip id a b l r = f '' (Icc a b ×ˢ Icc (0 : ℝ) 1) by
    rw [he]
    exact (isCompact_Icc.prod isCompact_Icc).image hf
  ext p
  constructor
  · rintro ⟨s, hs, z, hz, rfl⟩
    rw [← height_range (h.order _ hs)] at hz
    obtain ⟨q, hq, rfl⟩ := hz
    exact ⟨(s, q), ⟨hs, hq⟩, by simp [f, hl hs, hr hs]⟩
  rintro ⟨⟨s, q⟩, ⟨hs, hq⟩, rfl⟩
  refine ⟨s, hs, _, ?_, rfl⟩
  change (1 - q) * L s + q * R s ∈ _
  rw [hl hs, hr hs, ← height_range (h.order _ hs)]
  exact mem_image_of_mem _ hq

end TopologyByExample.FixedPointIndex.Crossing
