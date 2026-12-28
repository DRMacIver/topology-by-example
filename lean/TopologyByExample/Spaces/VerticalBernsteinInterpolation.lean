/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinCorrection
public import TopologyByExample.Spaces.VerticalBernsteinSigned

/-!
# Finite interpolation within each mode

A free edge can reach any point in a neighbourhood in its allowed region.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

namespace Mode

theorem adjust {A : Finset V} {x : V} (m : Mode) (hx : x ∉ A) :
    Shear.Local A x m.strict (m.region x).proj := by
  cases m
  · exact Shear.full hx
  · exact Shear.fibre hx

theorem interpolate {f : Motion} {T : Table} {m : Mode} {U : Set Motion} {x : V} {b : Bool}
    (hf : f ∈ m.permits) (ht : Fits f T) (hu : U ∈ 𝓝 f) (hx : x ∉ used T b) :
    ∀ᶠ y in 𝓝 (act b f x), y ∈ (m.region (act b f x)).carrier →
      ∃ g ∈ U, g ∈ m.permits ∧ Fits g T ∧ act b g x = y := by
  have hs := mt (ht.used b x).mp hx
  obtain ⟨u, hul, hue⟩ := (orient b m).adjust hs
  let g := fun y ↦ act b (u y * act b f)
  have hg : Tendsto g (𝓝 (act b f x)) (𝓝 f) := by
    simpa only [g, comp_def, one_mul, act_act] using!
      ((continuous_act b).tendsto _).comp (hul.mul_const (act b f))
  filter_upwards [hue, hg hu] with y hy hyu
  intro hey
  refine ⟨g y, hyu, ?_, ?_, ?_⟩
  · have hh := act_mem (mul_mem (act_mem hf b) hy.2.2) b
    rwa [orient_orient] at hh
  · apply fits_of_eval b
    intro p hp
    have hp' : endpoint (!b) p ∈ used T (!b) := used_iff.mpr ⟨p, hp, rfl⟩
    unfold g
    rw [act_act, Motion.mul_apply, ht.eval hp b, hy.2.1 _ hp']
  · have e := hy.1
    rw [orient_region, Region.proj_eq hey] at e
    simp only [g, act_act, Motion.mul_apply, e]

end Mode

end TopologyByExample.VerticalBernstein
