/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Cocardinal
public import TopologyByExample.Spaces.VerticalBernsteinExceptional
public import TopologyByExample.Spaces.VerticalBernsteinSigned

/-!
# Pulling a countable set of exceptional levels back through a step

An admissible old letter takes generic points away from any countable set of forbidden
levels on all but countably many fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

variable {P : ℂ → Prop} {f : Motion}

theorem through_scale (c : ℂˣ) (h : ∀ᶠ z in cocountable, P z) :
    ∀ᶠ z in cocountable, P (c.val * z) := by
  have hc : {z | ¬ P z}.Countable := mem_cocountable.mp h
  exact mem_cocountable.mpr (hc.preimage (mul_right_injective₀ c.ne_zero))

theorem through_varies {r : Region} (hf : Region.Varies r f)
    (h : ∀ᶠ z in cocountable, P z) :
    ∀ᶠ x in r.generic, P (f x).1 :=
  (Region.fresh_level hf (show {z | ¬ P z}.Countable from mem_cocountable.mp h)).mono
    fun _ hx ↦ not_not.mp hx

theorem through_motion (hf : Vertical f ∨ Varies f)
    (h : ∀ᶠ z in cocountable, P z) :
    ∀ᶠ z in cocountable, ∀ᶠ x in Region.generic (some z), P (f x).1 := by
  rcases hf with ⟨c, hc⟩ | hv
  · apply (through_scale c h).mono
    intro z hz
    have hm : ∀ᶠ x in Region.generic (some z), x.1 = z :=
      eventually_map.mpr (Eventually.of_forall fun _ ↦ rfl)
    exact hm.mono fun x hx ↦ by rwa [hc x, hx]
  · have hm : ∀ᶠ z in cocountable, Region.Varies (some z) f :=
      mem_cocountable.mpr (Motion.countable_constant_fibres hv)
    exact hm.mono fun _ hx ↦ through_varies hx h

theorem through_fixed (f : Motion) :
    ∀ᶠ z in cocountable, ∀ᶠ x in Region.generic (some z), f ≠ 1 → f x ≠ x := by
  by_cases he : f = 1
  · exact Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ hn ↦ (hn he).elim
  have hm : ∀ᶠ z in cocountable, ∃ x ∈ Region.carrier (some z), f x ≠ x :=
    mem_cocountable.mpr (Motion.countable_fixed_fibres he)
  exact hm.mono fun _ hx ↦ (Region.fresh_move hx).mono fun _ hy _ ↦ hy

end TopologyByExample.VerticalBernstein
