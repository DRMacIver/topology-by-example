/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Elementary
public import TopologyByExample.Theorems.FixedPointSweep.DualBounds
import Mathlib.Tactic.Ring

/-!
# Coordinate planes containing dual blocks

For the target grid no lower face has been subdivided separately.
A dual block lies in the coordinate plane through the face centre
obtained by fixing each active coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Panel

variable {m : ℕ} {A B C : Panel m} {x y z : V m}

/-- The affine plane perpendicular to the rectangle through its centre. -/
def normalPlane (A : Panel m) := {x : V m | ∀ i ∈ A.axes, x i = A.ctr i}

theorem plane_flats (A : Panel m) : OnFlats (m - A.dim) A.normalPlane := by
  have h : Module.finrank ℝ (directions A.axesᶜ) ≤ m - A.dim := by
    simpa only [Finset.card_compl, Fintype.card_fin, dim] using directions_le A.axesᶜ
  apply OnFlats.of_submodule A.ctr h
  intro x hx i hi
  have hi' : i ∈ A.axes := by simpa using hi
  exact sub_eq_zero.mpr (hx i hi')

theorem plane_closed (A : Panel m) : IsClosed A.normalPlane := by
  simp only [normalPlane, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply i) continuous_const

theorem plane_mix (hx : x ∈ A.normalPlane) (hy : y ∈ A.normalPlane) (t : ℝ) :
    mix t x y ∈ A.normalPlane := by
  intro i hi
  rw [mix_apply, hx i hi, hy i hi]
  ring

end Panel

namespace Cuts

variable {m : ℕ} {F : Cuts} {A B : Panel m} {x : V m}

theorem flag_plane (h : (F.tiling m).Flag A B x) : x ∈ A.normalPlane := by
  induction h with
  | point => exact fun _ _ ↦ rfl
  | @step B C z t prev hc hs _ _ ih =>
    refine Panel.plane_mix ih ?_ t
    intro i hi
    obtain ⟨hl, hu⟩ := agree prev.fst.1.1 hc.1 (prev.sub.trans hs) hi
    simp only [Panel.ctr, hl, hu]

theorem dual_plane (h : x ∈ (F.tiling m).dual A) :
    x ∈ A.normalPlane ∧ x ∈ cube m := by
  obtain ⟨_, h⟩ := h
  exact ⟨flag_plane h, (F.tiling m).bound h.last h.mem⟩

end Cuts

end TopologyByExample.FixedPointIndex.Sweep
