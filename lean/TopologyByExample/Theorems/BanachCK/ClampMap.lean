/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.RadialClamp
public import Mathlib.Topology.ContinuousMap.Compact

/-!
# Making extension operators norm preserving

Truncate the values of an extended function along rays at the norm of
the input. This leaves the prescribed values unchanged and ensures
preservation of the norm. Continuity, Lipschitz continuity and homogeneity
of the extension map are each preserved by this construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped NNReal

namespace TopologyByExample.BanachCK

open Banach

variable {X Y E : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Truncate the values of a continuous map at a prescribed radius. -/
def clampMap (p : ℝ × C(X, E)) : C(X, E) :=
  ⟨_, lipschitz_radialClamp.continuous.comp
    ((continuous_const (y := p.1)).prodMk p.2.continuous)⟩

/-- Truncation takes place pointwise. -/
@[simp] theorem clampMap_apply (p : ℝ × C(X, E)) (x : X) :
    clampMap p x = radialClamp p.1 (p.2 x) := rfl

/-- Joint Lipschitz continuity in the radius and input function. -/
theorem lipschitz_clampMap [CompactSpace X] :
    LipschitzWith 3 (clampMap (X := X) (E := E)) := by
  refine LipschitzWith.of_dist_le_mul fun p q ↦ ?_
  rw [NNReal.coe_ofNat, Prod.dist_eq, Real.dist_eq]
  refine (ContinuousMap.dist_le (by positivity)).mpr fun x ↦ ?_
  rw [clampMap_apply, clampMap_apply]
  exact dist_radialClamp_le (le_max_left _ _)
    ((ContinuousMap.dist_apply_le_dist x).trans (le_max_right _ _))

variable [CompactSpace Y] {s : C(Y, E) → C(X, E)}

/-- Truncate an extension at the norm of the input function. -/
def clampExtension (s : C(Y, E) → C(X, E)) (f : C(Y, E)) : C(X, E) := clampMap (‖f‖, s f)

/-- Pointwise formula for the modified extension. -/
@[simp] theorem clampExtension_apply (f : C(Y, E)) (x : X) :
    clampExtension s f x = radialClamp ‖f‖ (s f x) := rfl

/-- Homogeneous operators stay homogeneous. -/
theorem clampExtension_smul (hs : ∀ (r : ℝ) f, s (r • f) = r • s f) (r : ℝ) (f : C(Y, E)) :
    clampExtension s (r • f) = r • clampExtension s f := by
  refine ContinuousMap.ext fun x ↦ ?_
  rw [clampExtension_apply, hs, norm_smul]
  exact radialClamp_smul r ‖f‖ (s f x)

/-- The prescribed values of an extension are unchanged. -/
theorem clampExtension_extend {e : Y → X} (hs : ∀ f y, s f (e y) = f y)
    (f : C(Y, E)) (y : Y) : clampExtension s f (e y) = f y := by
  rw [clampExtension_apply, hs, radialClamp_of_norm_le (f.norm_coe_le_norm y)]

variable [CompactSpace X]

/-- Continuity of the modified operator. -/
theorem continuous_clampExtension (hs : Continuous s) : Continuous (clampExtension s) :=
  lipschitz_clampMap.continuous.comp (continuous_norm.prodMk hs)

/-- Lipschitz continuity of the modified operator, with an explicit bound. -/
theorem lipschitz_clampExtension {c : ℝ≥0} (hs : LipschitzWith c s) :
    LipschitzWith (3 * max 1 c) (clampExtension s) :=
  lipschitz_clampMap.comp (lipschitzWith_one_norm.prodMk hs)

/-- The modified operator never increases the norm. -/
theorem norm_clampExtension_le (f : C(Y, E)) : ‖clampExtension s f‖ ≤ ‖f‖ :=
  (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun _ ↦ norm_radialClamp_le (norm_nonneg _) _

/-- A genuine extension becomes norm preserving. -/
theorem norm_clampExtension {e : Y → X} (hs : ∀ f y, s f (e y) = f y) (f : C(Y, E)) :
    ‖clampExtension s f‖ = ‖f‖ := by
  refine le_antisymm (norm_clampExtension_le f)
    ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun y ↦ ?_)
  rw [← clampExtension_extend hs f y]
  exact (clampExtension s f).norm_coe_le_norm _

end TopologyByExample.BanachCK
