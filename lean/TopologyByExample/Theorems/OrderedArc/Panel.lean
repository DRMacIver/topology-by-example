/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanel.Move
public import TopologyByExample.Theorems.FixedPointCrossing.Motion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Realising a chain of panel moves in one open set

The complementary part of each arc is a compact obstacle.
Vertical motions can avoid this obstacle, so an arbitrary
chain of panels can be realised with compact support in
the region of the panels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.OrderedArc

open Panel Crossing Relation

variable {X : Type} [MetricSpace X] {O : Set X} {β γ : ℝ → X}

/-- Realisation with compact support in a specified open patch. -/
def Carries (O : Set X) (β γ : ℝ → X) : Prop :=
  ∃ J : Isotopy X, Supported J O ∧ ∀ s ∈ Icc (0 : ℝ) 1, J.map 1 (β s) = γ s

private theorem single (h : Move O β γ) (ho : IsOpen O)
    (hc : ContinuousOn β (Icc 0 1)) : Carries O β γ := by
  obtain ⟨e, a, b, l, r, d⟩ := h
  let B := β '' (Icc 0 1 \ Ioo a b)
  have hb : IsCompact B :=
    (isCompact_Icc.diff isOpen_Ioo).image_of_continuousOn (hc.mono sdiff_subset)
  have hclear (s) (hs : s ∈ Icc a b) (hlt : l s < r s)
      (z) (hz : z ∈ Icc (l s) (r s)) : e (s, 0, z) ∈ Bᶜ := by
    rintro ⟨u, ⟨hu, hu'⟩, he⟩
    have hi : s ∈ Ioo a b := by
      exact ⟨hs.1.lt_of_ne (fun h ↦ hlt.ne (h ▸ d.heights.left)),
        hs.2.lt_of_ne (fun h ↦ hlt.ne (h.symm ▸ d.heights.right))⟩
    exact d.clear s hi z hz u hu hu' he.symm
  obtain ⟨J, hJ, hj, he⟩ := d.heights.motion d.chart ho d.inside
    hb.isClosed.isOpen_compl hclear
  refine ⟨J, hJ, fun s hs ↦ ?_⟩
  by_cases hi : s ∈ Ioo a b
  · have h' := Ioo_subset_Icc_self hi
    rw [d.start s h', he s h', d.finish s h']
  exact (hj 1 _ (fun hx ↦ hx ⟨s, ⟨hs, hi⟩, rfl⟩)).trans (d.outside s hs hi)

/-- The intermediate arcs need no separate continuity hypotheses. -/
theorem panels (h : ReflTransGen (Move O) β γ) (ho : IsOpen O)
    (hc : ContinuousOn β (Icc 0 1)) : Carries O β γ := by
  induction h with
  | refl => exact ⟨.refl X, ⟨∅, isCompact_empty, empty_subset _, fun _ _ _ ↦ rfl⟩,
      fun _ _ ↦ rfl⟩
  | tail _ h ih =>
    obtain ⟨J, hJ, hj⟩ := ih
    obtain ⟨K, hK, hk⟩ := single h ho
      (((J.map 1).continuous.comp_continuousOn hc).congr (fun s hs ↦ (hj s hs).symm))
    exact ⟨J.trans K, hJ.trans hK, fun s hs ↦
      (congrArg (K.map 1) (hj s hs)).trans (hk s hs)⟩

assert_standard_axioms panels

end TopologyByExample.FixedPointIndex.OrderedArc
