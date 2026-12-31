/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Thickening
public import Mathlib.Topology.Constructions.SumProd

/-!
# Reading nearby maps in one chart

A uniform neighbourhood of a parametrised compactum in an open
chart still admits coordinates there. The estimates in both directions
follow by thickening the graph inside the product of the parameter
space and the range space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {P X Y : Type} [MetricSpace P] [CompactSpace P] [MetricSpace X] [MetricSpace Y]

/-- Read a continuous map close to a compact parametrised set in the
same chart, with a prescribed coordinate tolerance. -/
theorem arc_coordinates {e : Y → X} (he : IsOpenEmbedding e)
    {a : P → Y} (ha : Continuous a) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ f : P → X, Continuous f → (∀ s, dist (f s) (e (a s)) < δ) →
      ∃ d : P → Y, Continuous d ∧ (∀ s, e (d s) = f s) ∧ ∀ s, dist (d s) (a s) < ε := by
  let W := {p : P × Y | dist p.2 (a p.1) < ε}
  have hw : IsOpen W := isOpen_lt (continuous_snd.dist (ha.comp continuous_fst)) continuous_const
  let j := Prod.map (Homeomorph.refl P) e
  have hj : IsOpenMap j := ((Homeomorph.refl P).isOpenEmbedding.prodMap he).isOpenMap
  let b (s) := (s, e (a s))
  have hb : Continuous b := continuous_id.prodMk (he.continuous.comp ha)
  have hs : range b ⊆ j '' W := range_subset_iff.mpr fun s ↦
    ⟨(s, a s), (dist_self _).trans_lt hε, rfl⟩
  obtain ⟨δ, hδ, hd⟩ := (isCompact_range hb).exists_cthickening_subset_open (hj _ hw) hs
  refine ⟨δ, hδ, fun f hf hnear ↦ ?_⟩
  have h (s) : ∃ y, e y = f s ∧ dist y (a s) < ε := by
    have hdist : dist (s, f s) (b s) ≤ δ := by
      rw [Prod.dist_eq]
      exact max_le ((dist_self _).trans_le hδ.le) (hnear s).le
    obtain ⟨⟨u, y⟩, hu, heq⟩ := hd (mem_cthickening_of_dist_le _ _ _ _ (mem_range_self s) hdist)
    obtain rfl : u = s := congrArg Prod.fst heq
    exact ⟨y, congrArg Prod.snd heq, hu⟩
  choose d heq hdist using h
  refine ⟨d, he.isEmbedding.continuous_iff.mpr ?_, heq, hdist⟩
  rwa [show e ∘ d = f from funext heq]

/-- Uniform control in the other direction, with the nearby points
expressed first in coordinates. -/
theorem arc_image_control {e : Y → X} (he : Continuous e)
    {a : P → Y} (ha : Continuous a) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ s y, dist y (a s) < δ → dist (e y) (e (a s)) < ε := by
  let W := {p : P × Y | dist (e p.2) (e (a p.1)) < ε}
  have hw : IsOpen W := isOpen_lt
    ((he.comp continuous_snd).dist (he.comp (ha.comp continuous_fst))) continuous_const
  let b (s) := (s, a s)
  have hb : Continuous b := continuous_id.prodMk ha
  have hs : range b ⊆ W := range_subset_iff.mpr fun _ ↦ (dist_self _).trans_lt hε
  obtain ⟨δ, hδ, hd⟩ := (isCompact_range hb).exists_cthickening_subset_open hw hs
  refine ⟨δ, hδ, fun s y hy ↦ ?_⟩
  have hdist : dist (s, y) (b s) ≤ δ := by
    rw [Prod.dist_eq]
    exact max_le ((dist_self _).trans_le hδ.le) hy.le
  exact hd (mem_cthickening_of_dist_le _ _ _ _ (mem_range_self s) hdist)

end TopologyByExample.FixedPointIndex
