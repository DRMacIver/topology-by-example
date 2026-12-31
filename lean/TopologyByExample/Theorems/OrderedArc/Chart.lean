/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedArc.Panel
public import TopologyByExample.Theorems.FixedPointPanel.Bend
import TopologyByExample.Theorems.FixedPointPanel.Chain
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Extending a moving arc inside a prescribed neighbourhood

A continuous family of charts which agree on neighbourhoods
of the two ends may be restricted to the unit segment on the
first axis. Use panels to realise the resulting change between
any two parameters, with support near the active tracks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.OrderedArc

open Crossing Panel TorusTrick

variable {X T : Type} [MetricSpace X] [TopologicalSpace T] {F : T → E → X}
  {W : Set E} {O : Set X}

/-- The closed set of parameters not in a given stationary open set. -/
def active (W : Set E) : Set ℝ :=
  Icc (0 : ℝ) 1 \ axis ⁻¹' W

theorem compact_active (hw : IsOpen W) : IsCompact (active W) :=
  isCompact_Icc.diff (hw.preimage continuous_axis)

/-- Realising a family of arcs with support confined to an open
neighbourhood of the tracks of the active parameters. -/
theorem chart_motion [PreconnectedSpace T]
    (he : ∀ t, IsOpenEmbedding (F t)) (hc : Continuous fun p : T × E ↦ F p.1 p.2)
    (hw : IsOpen W) (h₀ : axis 0 ∈ W) (h₁ : axis 1 ∈ W)
    (hfix : ∀ t u x, x ∈ W → F u x = F t x)
    (ho : IsOpen O) (h : ∀ t s, s ∈ active W → F t (axis s) ∈ O) (a b : T) :
    Carries O (F a ∘ axis) (F b ∘ axis) := by
  let σ (t : T) (s : ℝ) := if s ∈ Ioo (0 : ℝ) 1 then F t (axis s) else F a (axis s)
  have hs (t : T) : EqOn (σ t) (F t ∘ axis) (Icc 0 1) := by
    intro s hs
    by_cases hi : s ∈ Ioo (0 : ℝ) 1
    · exact ite_eq_left hi
    have hw' : axis s ∈ W := by
      rcases hs.1.eq_or_lt with hh | hh
      · exact hh ▸ h₀
      rcases hs.2.eq_or_lt with hh' | hh'
      · exact hh'.symm ▸ h₁
      exact (hi ⟨hh, hh'⟩).elim
    exact (ite_eq_right hi).trans (hfix _ _ _ hw')
  have hh (t u) : EqOn (σ t) (σ u) (Ioo (0 : ℝ) 1)ᶜ :=
    fun _ hx ↦ (ite_eq_right hx).trans (ite_eq_right hx).symm
  have hm := chain he hc hw hfix h₀ h₁ ho
    (fun t s hs hw ↦ h t s ⟨Ioo_subset_Icc_self hs, hw⟩) hs hh a b
  obtain ⟨J, hj, heq⟩ := panels hm ho
    (((he a).continuous.comp continuous_axis).continuousOn.congr (hs a))
  exact ⟨J, hj, fun s h' ↦ (congrArg (J.map 1) (hs a h').symm).trans
    ((heq s h').trans (hs b h'))⟩

assert_standard_axioms chart_motion

end TopologyByExample.FixedPointIndex.OrderedArc
