/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.Marks

/-!
# Recovering ordinary points after omitting two marked fibres

Approximation at a fixed vertex by rational times works after removing
any two times, except in the extra layer over zero. A continuous self-map
fixing these approximations can only send an ordinary point to a
specialization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CoreBase.Space

variable {F : Type} [TopologicalSpace F] {v : F × Grid} {P C Q : Bool}

/-- To force specialization at an ordinary point it suffices to fix
the marks at the same vertex and tag outside two specialization cones. -/
theorem ordinary_specializes_of_approximation (x : Space v P C Q) (hx : ¬ x.tag)
    (f : Space v P C Q → Space v P C Q) (hf : Continuous f) (a b : Space v P C Q)
    (h : ∀ y ∈ marks v P C Q, y.val.2 = x.val.2 → ¬(a ⤳ y) → ¬(b ⤳ y) → f y = y) :
    x ⤳ f x := by
  let D : Set ℝ := range (Rat.cast : ℚ → ℝ) \ {a.time, b.time}
  have hd : Dense D := Rat.denseRange_cast.sdiff_finite ((finite_singleton b.time).insert a.time)
  have h0 : x.tag → 0 ∈ D := fun ht ↦ (hx ht).elim
  have hfix (y : Space v P C Q) (hy : y.time ∈ D) (he : y.val.2 = x.val.2) : f y = y :=
    h y hy.1 he (fun hs ↦ hy.2 (Or.inl (spec_time hs).symm))
      (fun hs ↦ hy.2 (Or.inr (spec_time hs).symm))
  have ht : x.time = (f x).time := by
    by_contra hne
    obtain ⟨y, hy, hdy, hyx⟩ := nearby (isOpen_ne_fun continuous_time (continuous_time.comp hf))
      hne hd h0
    exact hy (congrArg time (hfix y hdy hyx).symm)
  rw [subtype_specializes_iff]
  apply Specializes.prod (specializes_iff_eq.mpr ht)
  refine specializes_iff_forall_open.mpr ?_
  intro U hu hm
  obtain ⟨y, hy, hdy, hyx⟩ := nearby
    (hu.preimage (continuous_subtypeVal.comp hf).snd) hm hd h0
  change (f y).val.2 ∈ U at hy
  rwa [hfix y hdy hyx, hyx] at hy

end TopologyByExample.CoreBase.Space
