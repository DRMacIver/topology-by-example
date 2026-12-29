/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Move
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# A compactly supported coordinate model

A closed working region contains all fixed points in its interior.
The Euclidean homeomorphism agrees there with the original map in a
single chart. We keep both conditions under coordinate changes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X E F : Type} [MetricSpace X] [MetricSpace E] [MetricSpace F]

/-- A Euclidean model of all the fixed points in one chart. -/
structure Model (D : Set E) (h : X ≃ₜ X) (e : E → X) (H : E ≃ₜ E) : Prop where
  /-- Open coordinate chart. -/
  chart : IsOpenEmbedding e
  /-- Compact support in coordinates. -/
  support : Inside H univ
  /-- All actual fixed points are interior to the working region. -/
  fixed : ∀ x, h x = x → x ∈ e '' interior D
  /-- Correct coordinate expression throughout the working region. -/
  agree : ∀ z ∈ D, e (H z) = h (e z)

namespace Model

variable {D : Set E} {h : X ≃ₜ X} {e : E → X} {H : E ≃ₜ E} {z : E}

theorem interior_of_fixed (a : Model D h e H) (hz : z ∈ D) (hf : H z = z) :
    z ∈ interior D := by
  obtain ⟨w, hw, he⟩ := a.fixed (e z) ((a.agree z hz).symm.trans (congrArg e hf))
  exact a.chart.injective he ▸ hw

theorem change (a : Model D h e H) (W : E ≃ₜ F) {C : Set F} (hC : MapsTo W.symm C D)
    (hf : ∀ x ∈ interior D, H x = x → W x ∈ interior C) :
    Model C h (e ∘ W.symm) ((W.symm.trans H).trans W) where
  chart := a.chart.comp W.symm.isOpenEmbedding
  support := by
    obtain ⟨K, -, hk, ht⟩ := a.support
    refine ⟨W '' K, subset_univ _, hk.image W.continuous, fun x hx ↦ ?_⟩
    rw [Homeomorph.trans_apply, Homeomorph.trans_apply,
      ht _ (fun hw ↦ hx ⟨_, hw, W.apply_symm_apply x⟩), W.apply_symm_apply]
  fixed x hx := by
    obtain ⟨y, hy, rfl⟩ := a.fixed x hx
    have hy' : H y = y := a.chart.injective ((a.agree y (interior_subset hy)).trans hx)
    exact ⟨W y, hf y hy hy', congrArg e (W.symm_apply_apply y)⟩
  agree y hy := by
    simp only [Function.comp_apply, Homeomorph.trans_apply, W.symm_apply_apply]
    exact a.agree _ (hC hy)

end Model

end TopologyByExample.FixedPointIndex.Cancellation
