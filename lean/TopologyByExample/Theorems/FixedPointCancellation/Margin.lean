/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Model
import Mathlib.Topology.Order.Compact

/-!
# Excluding new fixed points outside a working region

A change supported on a closed region fixes its boundary as well.
A subsequent small motion cannot create fixed points on the compact
complement of the interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X E : Type} [MetricSpace X] [MetricSpace E]
  {D : Set E} {e : E → X} {H : E ≃ₜ E} {h : X ≃ₜ X}

/-- A homeomorphism fixing the exterior of a set fixes the complement
of its interior. -/
theorem boundary_fix (K : E ≃ₜ E) (hk : ∀ x ∉ D, K x = x) :
    ∀ x ∉ interior D, K x = x := by
  have hd : Dᶜ ⊆ {x | K x = x} := fun x hx ↦ hk x hx
  have hc := closure_minimal hd (isClosed_eq K.continuous continuous_id)
  rw [closure_compl] at hc
  exact fun _ hx ↦ hc hx

/-- The homeomorphism moves all points off the interior by a uniformly
positive amount. -/
theorem Model.margin [CompactSpace X] (a : Model D h e H) :
    ∃ ε > 0, ∀ x ∉ e '' interior D, ε ≤ dist (h x) x := by
  let C := (e '' interior D)ᶜ
  have hc : IsCompact C :=
    (a.chart.isOpenMap _ isOpen_interior).isClosed_compl.isCompact
  rcases C.eq_empty_or_nonempty with he | he
  · exact ⟨1, one_pos, fun x hx ↦ ((he ▸ (show x ∈ C from hx)) : x ∈ (∅ : Set X)).elim⟩
  obtain ⟨x, hx, hmin⟩ := hc.exists_isMinOn he (h.continuous.dist continuous_id).continuousOn
  exact ⟨_, dist_pos.mpr (fun h' ↦ hx (a.fixed x h')), fun _ hy ↦ hmin hy⟩

/-- A chart realization preserves a prescribed stationary exterior. -/
theorem outside_lift {K : E ≃ₜ E} {F : X ≃ₜ X} (he : ∀ z, F (e z) = e (K z))
    (ho : ∀ x ∉ range e, F x = x) (hk : ∀ z ∉ D, K z = z) :
    ∀ x ∉ e '' D, F x = x := by
  intro x hx
  by_cases h : x ∈ range e
  · obtain ⟨z, rfl⟩ := h
    rw [he, hk z (fun h ↦ hx (mem_image_of_mem _ h))]
  exact ho x h

end TopologyByExample.FixedPointIndex.Cancellation
