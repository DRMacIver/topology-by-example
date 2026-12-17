/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.TinyBundle013
public import TopologyByExample.Theorems.BooleanAxes
import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.SparseTwin042

/-!
# An uncountable compact factor with Boolean homeomorphism group

The distinct spectra of the axes force sharp transitivity. This supplies
a compact uncountable factor for which every proper closed set is countable,
so homeomorphisms split off the factor in products with countable
hyperconnected T₁ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.Spaces.Incidence.BooleanFactor

open Axes HomeoGroups

/-- The compact incidence space on the restricted product of Boolean groups. -/
abbrev X := AxisCompact.Point data

instance sharp : UniquelyHomogeneousSpace X := AxisCompact.sharpY data

instance comm : AbelianHomeomorphismGroup X where
  out f g := by
    obtain ⟨a, ha⟩ := AxisCompact.shiftY data f
    obtain ⟨b, hb⟩ := AxisCompact.shiftY data g
    apply Homeomorph.ext
    intro x
    change g (f x) = f (g x)
    rw [hb, ha, ha, hb]
    change b * (a * AxisCompact.val data x) = a * (b * AxisCompact.val data x)
    rw [← mul_assoc, ← mul_assoc, family_comm b a]

instance bi : BihomogeneousSpace X where
  out x y := by
    let a := AxisCompact.val data y * (AxisCompact.val data x)⁻¹
    have h : AxisCompact.val data y = a * AxisCompact.val data x :=
      (inv_mul_cancel_right _ _).symm
    refine ⟨AxisCompact.leftY data a, h.symm, ?_⟩
    change a * AxisCompact.val data y = AxisCompact.val data x
    rw [h, ← mul_assoc, ← sq, show a ^ 2 = 1 by
      simpa only [sq, family_inv a] using inv_mul_cancel a, one_mul]

instance torsionX : TorsionHomeomorphismGroup X := bihomogeneous_abelian_torsion

/-- All proper closed subsets of the first factor are countable. -/
theorem split (Y : Type) [TopologicalSpace Y] [T1Space Y] [Countable Y]
    [PreirreducibleSpace Y] [Nonempty Y] : SplitsProduct X Y :=
  splits_of_countable_closed fun _ ↦ AxisCompact.closed_countable data

end TopologyByExample.Spaces.Incidence.BooleanFactor
