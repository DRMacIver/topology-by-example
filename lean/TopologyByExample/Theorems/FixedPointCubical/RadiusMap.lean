/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Dust
public import TopologyByExample.Theorems.BrownMonotoneEngulfing

/-!
# Fitting the model shell between two radii

First adjust the inner radius. A second scalar bend fixes the
new inner sphere and places the outer sphere at its target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Seam
open scoped Topology

variable {S V Q T : Set Pt} {σ : Signs} {F : Pt → Bit} {x y a : Pt} {t : ℝ}

variable {r R : ℝ}

open BrownMonotone

theorem radius_order (hr : 0 < r) (hh : r < R) (hR : R < 1) :
    ∃ e : ℝ ≃o ℝ, e 0 = 0 ∧ e 1 = r ∧ e 5 = R := by
  let f := bendOrderIso 0 1 r 6 one_pos (by norm_num) hr (by linarith)
  have hf₀ : f 0 = 0 := bendOrderIso_apply_le _ _ _ _ _ _ _ _ le_rfl
  have hf₁ : f 1 = r := bendOrderIso_apply_middle ..
  have hf₆ : f 6 = 6 := bendOrderIso_apply_ge _ _ _ _ _ _ _ _ le_rfl
  have ha : r < f 5 := hf₁ ▸ f.strictMono (by norm_num : (1 : ℝ) < 5)
  have hb : f 5 < 6 := hf₆ ▸ f.strictMono (by norm_num : (5 : ℝ) < 6)
  let g := bendOrderIso r (f 5) R 6 ha hb hh (by linarith)
  refine ⟨f.trans g, ?_, ?_, ?_⟩
  · change g (f 0) = 0
    rw [hf₀]
    exact bendOrderIso_apply_le _ _ _ _ _ _ _ _ hr.le
  · change g (f 1) = r
    rw [hf₁]
    exact bendOrderIso_apply_le _ _ _ _ _ _ _ _ le_rfl
  exact bendOrderIso_apply_middle r (f 5) R 6 ha hb hh (by linarith)

theorem radius_map (x : Pt) (hr : 0 < r) (hh : r < R) (hR : R < 1) :
    ∃ f : Pt ≃ₜ Pt, f 0 = x ∧ ∀ z ∈ Rim.annulus, dist (f z) x ∈ Icc r R := by
  obtain ⟨e, he, h₁, h₅⟩ := radius_order hr hh hR
  let f : Pt ≃ₜ Pt := (radialHomeomorph e he).trans (Homeomorph.addRight x)
  refine ⟨f, ?_, fun z hz ↦ ?_⟩
  · change radialMap e (0 : Pt) + x = x
    rw [radialMap_zero, zero_add]
  change dist (radialMap e z + x) x ∈ Icc r R
  rw [dist_eq_norm, add_sub_cancel_right, norm_radialMap e he, ← h₁, ← h₅]
  exact ⟨e.monotone hz.1, e.monotone hz.2⟩

end TopologyByExample.FixedPointIndex.Cubical
