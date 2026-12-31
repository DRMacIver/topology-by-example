/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationEdges.Lines
import Mathlib.Tactic.FinCases

/-!
# Changing the order of three coordinates

Move the normal coordinate to the middle position. A compact model
transports by conjugation, and affine transition formulas remain affine.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Stations
open Cancellation Sweep

local notation "R" => ℝ × ℝ × ℝ

/-- Change from horizontal coordinates and normal to station, normal and level. -/
def axes : P ≃ₗ[ℝ] R where
  toFun x := (x.1 0, x.2, x.1 1)
  invFun y := (![y.1, y.2.2], y.2.1)
  left_inv x := by
    refine Prod.ext ?_ rfl
    funext i
    fin_cases i <;> rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- The same coordinate change as a homeomorphism. -/
def frame : P ≃ₜ R := axes.toContinuousLinearEquiv.toHomeomorph

variable {X : Type} [MetricSpace X] {e : R → X} {x : P} {f : X → X}

omit [MetricSpace X] in
/-- Transport a compact chart germ to the coordinates used by the edge lemma. -/
theorem model_in_frame (h : ChartGerm e f (frame x)) :
    Model (f ∘ e ∘ frame) (e ∘ frame) x := by
  obtain ⟨H, ⟨K, hk, hh⟩, hf⟩ := h
  let L := (frame.trans H).trans frame.symm
  have hl : Inside L univ := by
    refine ⟨frame.symm '' K, subset_univ _, hk.image frame.symm.continuous, fun v hv ↦ ?_⟩
    have hn : frame v ∉ K := fun h ↦ hv ⟨_, h, frame.symm_apply_apply v⟩
    rw [show L v = frame.symm (H (frame v)) from rfl, hh _ hn, Homeomorph.symm_apply_apply]
  refine ⟨L, hl, ?_⟩
  filter_upwards [(frame.continuous.tendsto x).eventually hf] with v hv
  change f (e (frame v)) = e (frame (frame.symm (H (frame v))))
  rw [Homeomorph.apply_symm_apply, hv]

/-- Undo the coordinate change on an affine germ. -/
theorem affine_in_frame {G : X ≃ₜ X} {z : R}
    (h : Regular (G ∘ f ∘ e ∘ frame) (e ∘ frame) (frame.symm z)) :
    ∃ (A : R →ₗ[ℝ] R) (c : R), ∀ᶠ t in 𝓝 z, G (f (e t)) = e (A t + c) := by
  obtain ⟨H, ⟨F, b, ha⟩, hh⟩ := h
  let A := (axes.toLinearMap.comp F).comp axes.symm.toLinearMap
  refine ⟨A, axes b, ?_⟩
  filter_upwards [(frame.symm.continuous.tendsto z).eventually (ha.and hh)] with t ht
  obtain ⟨h₁, h₂⟩ := ht
  change G (f (e (frame (frame.symm t)))) = e (frame (H (frame.symm t))) at h₂
  rw [Homeomorph.apply_symm_apply, h₁] at h₂
  exact h₂.trans (congrArg e (map_add axes _ _))

end TopologyByExample.FixedPointIndex.Stations
