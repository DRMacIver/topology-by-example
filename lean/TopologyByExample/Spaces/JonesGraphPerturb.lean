/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphPulses
public import TopologyByExample.Spaces.JonesGraphFrozen

/-!
# Arbitrarily small independent changes to the three coefficients

The neighbourhood of a draft can accommodate any sufficiently small
perturbation by a fixed pulse. The same choice works over all nearby
starting drafts.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Draft

/-- Three changes with a common perturbation profile. -/
def Perturbed (d e : Draft) (b : Pulse) (u v w : ℝ) : Prop :=
  e.val = d.val + b.direction (u, v, w)

namespace Perturbed

variable {d e : Draft} {b : Pulse} {u v w : ℝ}

theorem axis (h : Perturbed d e b u v w) (x : ℝ) :
    e.axis x = d.axis x + u * b.f x := by
  rw [axis_apply, axis_apply, h, add_assoc]
  rfl

theorem slope (h : Perturbed d e b u v w) (x : ℝ) :
    e.axis.slope x = d.axis.slope x + u * deriv b.f x := by
  rw [Draft.slope, Draft.slope, h, add_assoc]
  rfl

theorem scale (h : Perturbed d e b u v w) (x : ℝ) :
    (e.skew.over x).scale = (d.skew.over x).scale + v * b.f x := by
  rw [over_scale, over_scale, h, add_assoc]
  rfl

theorem bias (h : Perturbed d e b u v w) (x : ℝ) :
    (e.skew.over x).bias = (d.skew.over x).bias + w * b.f x := by
  rw [over_bias, over_bias, h]
  rfl

theorem frozen (h : Perturbed d e b u v w) {P : Set ℝ} (hp : ∀ x ∈ P, b.f x = 0) :
    Frozen P d e := by
  intro x hx
  have hz := hp x hx
  exact ⟨by rw [h.axis, hz, mul_zero, add_zero], Rise.eq_of_coefficients
    (by rw [h.scale, hz, mul_zero, add_zero]) (by rw [h.bias, hz, mul_zero, add_zero])⟩

end Perturbed

theorem perturb {d : Draft} {U : Set Draft} (hu : U ∈ 𝓝 d) (b : Pulse) :
    ∀ᶠ z : Draft × ℝ × ℝ × ℝ in 𝓝 (d, 0, 0, 0),
      ∃ e ∈ U, Perturbed z.1 e b z.2.1 z.2.2.1 z.2.2.2 := by
  let f (z : Draft × ℝ × ℝ × ℝ) := z.1.val + b.direction z.2
  have hf : Continuous f := (continuous_subtypeVal.comp continuous_fst).add
    (b.continuous_direction.comp continuous_snd)
  have h : f (d, 0, 0, 0) = d.val := (congrArg (d.val + ·) b.direction_zero).trans (add_zero _)
  have ht := hf.tendsto (d, 0, 0, 0)
  rw [h] at ht
  exact ht.eventually (near hu)

theorem horizontal {d : Draft} {U : Set Draft} (hu : U ∈ 𝓝 d) (b : Pulse) :
    ∀ᶠ t : ℝ in 𝓝 0, ∃ e ∈ U, Perturbed d e b t 0 0 := by
  have hf : Continuous (fun t : ℝ ↦ (d, t, (0 : ℝ), (0 : ℝ))) :=
    continuous_const.prodMk (continuous_id.prodMk continuous_const)
  exact (hf.tendsto _).eventually (perturb hu b)

theorem multiplier {d : Draft} {U : Set Draft} (hu : U ∈ 𝓝 d) (b : Pulse) :
    ∀ᶠ t : ℝ in 𝓝 0, ∃ e ∈ U, Perturbed d e b 0 t 0 := by
  have hf : Continuous (fun t : ℝ ↦ (d, (0 : ℝ), t, (0 : ℝ))) :=
    continuous_const.prodMk (continuous_const.prodMk (continuous_id.prodMk continuous_const))
  exact (hf.tendsto _).eventually (perturb hu b)

end Draft

end TopologyByExample.JonesGraph
