/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Narrow neighbourhoods for compact partial graphs

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Topology TopologicalSpace

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y] {G R : Set (X × Y)}

/-- Uniform control of the second coordinate on a compact partial graph. -/
theorem control_graph (hc : IsCompact G) (hi : InjOn Prod.fst G) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ p ∈ G, ∀ q ∈ G, dist p.1 q.1 < δ → dist p.2 q.2 < ε := by
  let D := (G ×ˢ G) ∩ {p | ε ≤ dist p.1.2 p.2.2}
  have hd : IsCompact D := (hc.prod hc).inter_right (isClosed_le continuous_const
    (continuous_fst.snd.dist continuous_snd.snd))
  rcases D.eq_empty_or_nonempty with he | hn
  · refine ⟨1, zero_lt_one, fun p hp q hq _ ↦ lt_of_not_ge fun h ↦ ?_⟩
    exact (show (p, q) ∉ D by rw [he]; simp) ⟨⟨hp, hq⟩, h⟩
  obtain ⟨⟨x, y⟩, ⟨⟨hx, hy⟩, hxy⟩, hmin⟩ := hd.exists_isMinOn hn
    (continuous_fst.fst.dist continuous_snd.fst).continuousOn
  refine ⟨dist x.1 y.1, dist_pos.mpr ?_, fun p hp q hq h ↦ lt_of_not_ge fun h' ↦ ?_⟩
  · intro h
    change ε ≤ dist x.2 y.2 at hxy
    rw [show x = y from hi hx hy h, dist_self] at hxy
    exact hε.not_ge hxy
  · exact h.not_ge (hmin (show (p, q) ∈ D from ⟨⟨hp, hq⟩, h'⟩))

/-- A compact graph on a partial domain admits arbitrarily narrow open neighbourhoods
in the product. -/
theorem narrow_graph (hc : IsCompact G) (hi : InjOn Prod.fst G) (hr : IsOpen R)
    (hs : G ⊆ R) {ε : ℝ} (hε : 0 < ε) :
    ∃ U, IsOpen U ∧ closure U ⊆ R ∧
      (∀ x y z, (x, y) ∈ U → (x, z) ∈ U → dist y z < ε) ∧ G ⊆ U := by
  obtain ⟨δ, hδ, hd⟩ := hc.exists_cthickening_subset_open hr hs
  obtain ⟨η, hη, hh⟩ := control_graph hc hi (half_pos hε)
  let r := min δ (min (η / 2) (ε / 4))
  have hr' : 0 < r := by unfold r; positivity
  refine ⟨Metric.thickening r G, Metric.isOpen_thickening, ?_, ?_, Metric.self_subset_thickening
    hr' _⟩
  · exact (Metric.closure_thickening_subset_cthickening _ _).trans
      ((Metric.cthickening_mono (min_le_left _ _) _).trans hd)
  · intro x y z hy hz
    obtain ⟨a, ha, h₁⟩ := Metric.mem_thickening_iff.mp hy
    obtain ⟨b, hb, h₂⟩ := Metric.mem_thickening_iff.mp hz
    rw [Prod.dist_eq, max_lt_iff] at h₁ h₂
    have hη' : r ≤ η / 2 := (min_le_right _ _).trans (min_le_left _ _)
    have hε' : r ≤ ε / 4 := (min_le_right _ _).trans (min_le_right _ _)
    have hab : dist a.1 b.1 < η := by
      have ha' : dist x a.1 < r := h₁.1
      have hb' : dist x b.1 < r := h₂.1
      linarith [dist_triangle_left a.1 b.1 x]
    have huy : dist y a.2 < r := h₁.2
    have huz : dist z b.2 < r := h₂.2
    linarith [hh _ ha _ hb hab, dist_triangle y a.2 b.2, dist_triangle_right y z b.2]

end TopologyByExample.FibreInterpolation
