/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Rational
public import TopologyByExample.Theorems.LineBridges.Arc
public import TopologyByExample.Theorems.LineBridges.Closures
public import TopologyByExample.Theorems.LineBridges.Dispersion
public import TopologyByExample.Theorems.LineBridges.Feeble
public import TopologyByExample.Theorems.LineBridges.Invariants
public import TopologyByExample.Theorems.LineBridges.Meta
public import TopologyByExample.Theorems.LineBridges.Order
public import TopologyByExample.Theorems.LineBridges.Paths
public import TopologyByExample.Theorems.LineBridges.Retracts
public import TopologyByExample.Theorems.LineBridges.Tail
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# Properties of the rigid and periodic examples

The homeomorphism group of the periodic line is discrete in the
compact-open topology. Translating by the basic period gives an
element of infinite order without fixed points. Both lines have
free fundamental groups of countably infinite rank.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Example

theorem countable : CountableHomeomorphismGroup PeriodicLine :=
  periodic.rows.countable_group (periodic.dense_row 0)

theorem compact_open : CompactOpenHomeoGroup PeriodicLine :=
  periodic.rows.compact_open (periodic.dense_row 0)

theorem period : Pattern.Period (range periodic.offset) √2 := by
  simpa only [periodic_offset, Rat.cast_one, mul_one] using rational_period 1

theorem not_torsion : ¬ TorsionHomeomorphismGroup PeriodicLine :=
  periodic.not_torsion period basic_positive.ne'

theorem no_homeo_fixed : ¬ HomeomorphismFixedPointProperty PeriodicLine :=
  periodic.not_homeo_fixed period basic_positive.ne'

/-- The homotopy and homology of the rigid line. -/
theorem rigid_groups :
    (∀ y : RigidLine, Nonempty (FundamentalGroup RigidLine y ≃* FreeGroup (ℕ × ℕ))) ∧
      Nonempty (SingularHomology ℤ RigidLine 1 ≃ₗ[ℤ] ((ℕ × ℕ) →₀ ℤ)) ∧
      (∀ (R : Type) [CommRing R] (n : ℕ),
        Subsingleton (SingularHomology R RigidLine (n + 2))) ∧
      AsphericalSpace RigidLine :=
  natural.rows.countable_calculation.2

/-- The homotopy and homology of the periodic line. -/
theorem periodic_groups :
    (∀ y : PeriodicLine, Nonempty (FundamentalGroup PeriodicLine y ≃* FreeGroup (ℚ × ℕ))) ∧
      Nonempty (SingularHomology ℤ PeriodicLine 1 ≃ₗ[ℤ] ((ℚ × ℕ) →₀ ℤ)) ∧
      (∀ (R : Type) [CommRing R] (n : ℕ),
        Subsingleton (SingularHomology R PeriodicLine (n + 2))) ∧
      AsphericalSpace PeriodicLine :=
  periodic.rows.countable_calculation.2

end Example

end TopologyByExample.LineBridges
