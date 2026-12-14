/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.OmegaAxes
public import TopologyByExample.Spaces.AxisChain
public import TopologyByExample.Theorems.UnequalFactors
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# A nonseparable compact factor with Boolean homeomorphism group

The distinct spectra of the axes force sharp transitivity. This supplies
a compact uncountable factor for which every proper closed set is countable,
so homeomorphisms split off the factor in products with countable
hyperconnected T₁ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.Spaces.Incidence.OmegaFactor

open Axes.Omega HomeoGroups

/-- The nonseparable compact incidence space on the restricted product of Boolean groups. -/
abbrev X := AxisChain.Point chain

instance sharp : UniquelyHomogeneousSpace X := AxisChain.sharpY chain

instance comm : AbelianHomeomorphismGroup X where
  out f g := by
    obtain ⟨a, ha⟩ := AxisChain.shiftY chain f
    obtain ⟨b, hb⟩ := AxisChain.shiftY chain g
    apply Homeomorph.ext
    intro x
    change g (f x) = f (g x)
    rw [hb, ha, ha, hb]
    change b * (a * AxisChain.val chain x) = a * (b * AxisChain.val chain x)
    rw [← mul_assoc, ← mul_assoc, Axes.Omega.comm b a]

instance bi : BihomogeneousSpace X where
  out x y := by
    let a := AxisChain.val chain y * (AxisChain.val chain x)⁻¹
    have h : AxisChain.val chain y = a * AxisChain.val chain x :=
      (inv_mul_cancel_right _ _).symm
    refine ⟨AxisChain.leftY chain a, h.symm, ?_⟩
    change a * AxisChain.val chain y = AxisChain.val chain x
    rw [h, ← mul_assoc, ← sq, show a ^ 2 = 1 by
      simpa only [sq, Axes.Omega.inv a] using inv_mul_cancel a, one_mul]

instance torsionX : TorsionHomeomorphismGroup X := bihomogeneous_abelian_torsion

/-- All proper closed subsets of the first factor are countable. -/
theorem split (Y : Type) [TopologicalSpace Y] [T1Space Y] [Countable Y]
    [PreirreducibleSpace Y] [Nonempty Y] : SplitsProduct X Y :=
  splits_of_countable_closed fun _ ↦ AxisChain.closed_countable chain

end TopologyByExample.Spaces.Incidence.OmegaFactor
