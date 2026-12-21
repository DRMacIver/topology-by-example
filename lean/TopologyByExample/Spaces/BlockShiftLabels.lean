/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RatioCount
public import TopologyByExample.Theorems.RatioHomotopy
public import TopologyByExample.Theorems.RatioLimits
public import TopologyByExample.Theorems.ShiftClassifying

/-!
# Block labellings by the shift group

The finite bounds on ratios make this model locally compact even though
the group is infinite. The higher homotopy groups vanish and the integral
homology agrees with that of the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.BlockShiftLabels

open Copies Copies.Gates

attribute [local instance] Gates.countable

/-- Block labellings with bounded ratios, modulo simultaneous left translation. -/
abbrev Space := RatioBlocks.Space G

/-- The constant identity tail gives a point. -/
theorem nonempty : Nonempty Space := ⟨RatioBlocks.project (RatioBlocks.point 0 1)⟩

/-- Finite initial data and the final label specify a word. -/
theorem countable : Countable Space := RatioBlocks.countable

/-- Positive label tests separate distinct words in a sheet. -/
theorem t0 : T0Space Space := RatioBlocks.t0

/-- The open quotient has a countable basis. -/
theorem secondCountable : SecondCountableTopology Space := RatioBlocks.secondCountable

/-- The two orbits have a common constant tail after translation. -/
theorem ultraconnected : UltraconnectedSpace Space := RatioBlocks.ultraconnected

/-- A positive test bounds the level and the alphabet. -/
theorem locallyCompact : LocallyCompactSpace Space := RatioBlocks.locallyCompact

/-- Two limits lift to limits of the same ultrafilter on words. -/
theorem coherent : CoherentSpace Space := RatioBlocks.coherent

/-- Each covering chart is quasi-sober. -/
theorem quasiSober : QuasiSober Space := RatioBlocks.quasiSober

/-- Paths between orbits descend from the covering space. -/
theorem path_connected : PathPreconnectedSpace Space := RatioBlocks.path_connected

/-- Sphere maps into the covering space contract. -/
theorem aspherical : AsphericalSpace Space := RatioBlocks.aspherical

/-- Lifting loops gives the shift group as fundamental group. -/
theorem fundamentalGroup (x : Space) : Nonempty (G ≃* FundamentalGroup Space x) :=
  (RatioBlocks.fundamentalGroup x).map MulEquiv.symm

/-- Three generators suffice. -/
theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  Gates.fg_fundamentalGroup fundamentalGroup

/-- One of the generators is an involution. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  have := nonempty
  exact Gates.not_torsionFree fundamentalGroup

attribute [local instance] RatioBlocks.pathConnected aspherical

/-- First homology is infinite cyclic and all higher homology vanishes. -/
theorem homology : Nonempty (SingularHomology ℤ Space 1 ≃ₗ[ℤ] ℤ) ∧
    ∀ n, Subsingleton (SingularHomology ℤ Space (n + 2)) :=
  Gates.circle_homology fundamentalGroup

/-- The integral homology has just two generators in total. -/
theorem finitelyGeneratedHomology : FinitelyGeneratedHomologySpace Space :=
  (Gates.homology_properties fundamentalGroup).1

/-- Every homology group is free abelian. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace Space :=
  (Gates.homology_properties fundamentalGroup).2

/-- Degrees zero and one each contribute one to the sum of Betti numbers. -/
theorem eulerZero : EulerCharacteristicZeroSpace Space :=
  CWComplexes.euler_of_circle_homology homology

end TopologyByExample.BlockShiftLabels
