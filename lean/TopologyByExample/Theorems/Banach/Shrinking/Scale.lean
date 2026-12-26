/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Tolerance
public import Mathlib.Topology.MetricSpace.Cauchy
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Sequences

/-!
# Small inverse images at one scale

A continuous map from a complete metric space is a closed embedding
if every target point has neighbourhoods with arbitrarily small inverse
image. Each fixed scale is stable under sufficiently fine perturbation
measured on the target, even away from the image.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology Metric

namespace TopologyByExample.Banach.Shrinking

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y] {f : X → Y} {ε : ℝ}

/-- Every point of the target has a neighbourhood whose preimage
has all pairwise distances strictly less than the given bound. -/
def AtScale (f : X → Y) (ε : ℝ) : Prop :=
  ∀ y, ∃ V ∈ 𝓝 y, ∀ x z, f x ∈ V → f z ∈ V → dist x z < ε

/-- Combine a family of neighbourhoods into an open neighbourhood of the diagonal. -/
theorem exists_diagonal {R : Y → Y → Prop}
    (h : ∀ y, ∃ V ∈ 𝓝 y, ∀ a ∈ V, ∀ b ∈ V, R a b) :
    ∃ U : Set (Y × Y), IsOpen U ∧ (∀ y, (y, y) ∈ U) ∧ ∀ a b, (a, b) ∈ U → R a b := by
  refine ⟨interior {p | R p.1 p.2}, isOpen_interior, fun y ↦ ?_,
    fun _ _ hab ↦ interior_subset hab⟩
  obtain ⟨V, hv, hh⟩ := h y
  exact mem_interior_iff_mem_nhds.mpr (mem_of_superset (prod_mem_nhds hv hv)
    fun _ hp ↦ hh _ hp.1 _ hp.2)

/-- At a fixed scale, a positive continuous error bound suffices. -/
theorem AtScale.stable (h : AtScale f ε) :
    ∃ r : Y → ℝ, Continuous r ∧ (∀ y, 0 < r y) ∧
      ∀ g : X → Y, (∀ x, dist (f x) (g x) ≤ r (f x)) → AtScale g ε := by
  obtain ⟨U, ho, hd, hu⟩ := exists_diagonal
    (R := fun a b ↦ ∀ x z, f x = a → f z = b → dist x z < ε) (by
      intro y
      obtain ⟨V, hv, hm⟩ := h y
      exact ⟨V, hv, fun a ha b hb x z hx hz ↦ hm x z (hx.symm ▸ ha) (hz.symm ▸ hb)⟩)
  obtain ⟨r, hr, hp, hl, hc⟩ := Frechet.exists_tolerance ho hd
  refine ⟨r, hr, hp, fun g hg y ↦
    ⟨ball y (r y / 4), ball_mem_nhds _ (by have := hp y; positivity), fun x z hx hz ↦ ?_⟩⟩
  have hclose (a : X) (ha : g a ∈ ball y (r y / 4)) : dist y (f a) < 3 * r y := by
    linarith [hp y, hg a, hl (f a) y, dist_triangle (f a) (g a) y, mem_ball.mp ha,
      dist_comm y (f a)]
  exact hu _ _ (hc y _ _ (hclose x hx) (hclose z hz)) x z rfl rfl

/-- Completeness of the source forces closedness, as well as continuity
of the inverse. -/
theorem isClosedEmbedding_of_atScale [CompleteSpace X] (hf : Continuous f)
    (h : ∀ ε > 0, AtScale f ε) : IsClosedEmbedding f := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨hf, fun x z he ↦ ?_, fun s hs ↦ ?_⟩
  · by_contra hne
    obtain ⟨V, hv, hm⟩ := h _ (dist_pos.mpr hne) (f z)
    exact (hm x z (by rw [he]; exact mem_of_mem_nhds hv) (mem_of_mem_nhds hv)).false
  · refine isClosed_of_closure_subset fun y hy ↦ ?_
    obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp hy
    choose u hu he using hv
    have hv' : Tendsto (f ∘ u) atTop (𝓝 y) := (show f ∘ u = v from funext he).symm ▸ ht
    have hcu : CauchySeq u := by
      refine Metric.cauchySeq_iff.mpr fun ε hp ↦ ?_
      obtain ⟨V, hV, hm⟩ := h ε hp y
      obtain ⟨N, hN⟩ :=
        eventually_atTop.1 (show ∀ᶠ n in atTop, f (u n) ∈ V from hv' hV)
      exact ⟨N, fun m h₁ n h₂ ↦ hm _ _ (hN m h₁) (hN n h₂)⟩
    obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hcu
    exact ⟨x, hs.mem_of_tendsto hx (.of_forall hu),
      tendsto_nhds_unique ((hf.tendsto x).comp hx) hv'⟩

end TopologyByExample.Banach.Shrinking
