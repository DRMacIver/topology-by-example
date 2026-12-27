/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerPlan

/-!
# Assembling a homeomorphism from vertical maps

The inverse first recovers the original horizontal coordinate.
Each vertical inverse can then be evaluated at that coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

variable {M X B : Type} [TopologicalSpace M] [TopologicalSpace X]
  (h : M ≃ₜ M) (v : B → M × X ≃ₜ M × X)

/-- Apply the master map and every vertical map to the original input. -/
def combine (p : Total M B X) : Total M B X :=
  (h p.1, fun i ↦ (v i (p.1, p.2 i)).2)

/-- Recover the horizontal coordinate, then the vertical coordinates. -/
def recover (p : Total M B X) : Total M B X :=
  (h.symm p.1, fun i ↦ ((v i).symm (h.symm p.1, p.2 i)).2)

theorem continuous_combine : Continuous (combine h v) :=
  (h.continuous.comp continuous_fst).prodMk <| continuous_pi fun i ↦
    continuous_snd.comp ((v i).continuous.comp
      (continuous_fst.prodMk ((continuous_apply i).comp continuous_snd)))

theorem continuous_recover : Continuous (recover h v) :=
  (h.symm.continuous.comp continuous_fst).prodMk <| continuous_pi fun i ↦
    continuous_snd.comp ((v i).symm.continuous.comp
      ((h.symm.continuous.comp continuous_fst).prodMk ((continuous_apply i).comp continuous_snd)))

/-- The assembled homeomorphism on the decomposed product. -/
def assembly (hv : ∀ i p, (v i p).1 = p.1) : Total M B X ≃ₜ Total M B X where
  toFun := combine h v
  invFun := recover h v
  left_inv := by
    rintro ⟨m, x⟩
    refine Prod.ext (h.symm_apply_apply _) (funext fun i ↦ ?_)
    change ((v i).symm (h.symm (h m), (v i (m, x i)).2)).2 = x i
    rw [h.symm_apply_apply]
    have he : (m, (v i (m, x i)).2) = v i (m, x i) :=
      Prod.ext (hv i (m, x i)).symm rfl
    rw [he, Homeomorph.symm_apply_apply]
  right_inv := by
    rintro ⟨m, x⟩
    refine Prod.ext (h.apply_symm_apply _) (funext fun i ↦ ?_)
    let p := (h.symm m, x i)
    have he := hv i ((v i).symm p)
    rw [Homeomorph.apply_symm_apply] at he
    change (v i (p.1, ((v i).symm p).2)).2 = p.2
    rw [he, Prod.mk.eta, Homeomorph.apply_symm_apply]
  continuous_toFun := continuous_combine h v
  continuous_invFun := continuous_recover h v

end TopologyByExample.MartinPower
