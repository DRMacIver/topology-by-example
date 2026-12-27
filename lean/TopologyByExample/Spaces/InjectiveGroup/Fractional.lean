/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Squared
public import TopologyByExample.Spaces.InjectiveGroup.Extension
public import Mathlib.Topology.MetricSpace.Completion
import Mathlib.Tactic.Linarith

/-!
# Uniform injectivity of the fractional completion

The squared loss and arithmetic midpoints extend from cylinders to the
metric completion. All estimates pass to the completion by density.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

open UniformSpace

/-- The metric completion of the fractional cylinders. -/
abbrev Fractional (B : Base) := Completion (Cylinder B)

namespace Cylinder

variable {B : Base}

theorem uc_loss : UniformContinuous₂ (loss (B := B)) := by
  refine Metric.uniformContinuous_iff.mpr fun ε hε ↦ ⟨ε / 5, by positivity, ?_⟩
  rintro ⟨a, b⟩ ⟨c, d⟩ h
  change dist (a.loss b) (c.loss d) < ε
  rw [Prod.dist_eq, max_lt_iff] at h
  rw [Real.dist_eq, abs_lt]
  have h₁ := a.loss_change c b
  have h₂ := b.loss_change d c
  have h₃ := c.loss_change a d
  have h₄ := d.loss_change b a
  rw [loss_comm b, loss_comm d] at h₂
  rw [dist_comm] at h₃
  rw [loss_comm d, loss_comm b, dist_comm] at h₄
  constructor <;> linarith only [h.1, h.2, hε, h₁, h₂, h₃, h₄]

theorem uc_mid : UniformContinuous₂ (fun f g : Cylinder B ↦ (f.mid g : Fractional B)) := by
  refine Metric.uniformContinuous_iff.mpr fun ε hε ↦ ⟨ε / 2, half_pos hε, ?_⟩
  rintro ⟨a, b⟩ ⟨c, d⟩ h
  change dist (a.mid b : Fractional B) (c.mid d : Fractional B) < ε
  rw [Prod.dist_eq, max_lt_iff] at h
  rw [Completion.dist_eq]
  exact (mid_change _ _ _ _).trans_lt ((add_lt_add h.1 h.2).trans_eq (add_halves ε))

/-- Squared loss on the completion. -/
def completed (x y : Fractional B) : ℝ := Completion.extension₂ loss x y

/-- Midpoint on the completion. -/
def midpoint (x y : Fractional B) : Fractional B :=
  Completion.extension₂ (fun f g : Cylinder B ↦ (f.mid g : Fractional B)) x y

theorem completed_coe (f g : Cylinder B) : completed (f : Fractional B) g = f.loss g :=
  Completion.extension₂_coe_coe uc_loss _ _

theorem midpoint_coe (f g : Cylinder B) :
    midpoint (f : Fractional B) g = (f.mid g : Fractional B) :=
  Completion.extension₂_coe_coe uc_mid _ _

variable {T : Type*} [TopologicalSpace T] {x y : T → Fractional B}

theorem cont_loss (hx : Continuous x) (hy : Continuous y) :
    Continuous (fun t ↦ completed (x t) (y t)) :=
  (Completion.uniformContinuous_extension₂ loss).uniformContinuous.continuous.comp
    (hx.prodMk hy)

theorem cont_mid (hx : Continuous x) (hy : Continuous y) :
    Continuous (fun t ↦ midpoint (x t) (y t)) :=
  (Completion.uniformContinuous_extension₂
    (fun f g : Cylinder B ↦ (f.mid g : Fractional B))).uniformContinuous.continuous.comp
      (hx.prodMk hy)

end Cylinder
end
end TopologyByExample.InjectiveGroup
