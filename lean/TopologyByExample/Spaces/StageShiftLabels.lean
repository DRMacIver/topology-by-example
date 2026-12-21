/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StageHomotopy
public import TopologyByExample.Theorems.StageDownsets
public import TopologyByExample.Theorems.StageCount
public import TopologyByExample.Theorems.ShiftClassifying

/-!
# Shift labels along an incidence ray

Both principal open sets and singleton closures are finite. The group of
translations supplies torsion in the fundamental group, while the integral
homology is that of a circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.StageShiftLabels

open Copies Copies.Gates

attribute [local instance] Gates.countable

/-- The quotient of the ray of finite shift labellings. -/
abbrev Space := StageLabels.Space G

/-- The quotient of the weakly contractible covering space has a point. -/
theorem nonempty : Nonempty Space := StageLabels.pathConnected.nonempty

/-- Each stage has only countably many finite labellings. -/
theorem countable : Countable Space := StageLabels.countable

/-- The covering charts distinguish distinct orbits. -/
theorem t0 : T0Space Space := StageLabels.t0

/-- The stage and ratio bounds make each least open neighbourhood finite. -/
theorem locallyFinite : LocallyFiniteSpace Space := StageLabels.locallyFinite

/-- Only finitely many least open neighbourhoods contain any given point. -/
theorem metacompact : MetacompactSpace Space := StageLabels.metacompact

/-- All points have least neighbourhoods and finite closures. -/
theorem compactOpen : CompactOpenHomeoGroup Space := StageLabels.compactOpen

/-- The images of paths in the covering space join any two orbits. -/
theorem path_connected : PathPreconnectedSpace Space := StageLabels.path_connected

/-- Spheres lift to the weakly contractible covering space in degrees at least two. -/
theorem aspherical : AsphericalSpace Space := StageLabels.aspherical

/-- Each lifted loop determines a shift group element. -/
theorem fundamentalGroup (x : Space) : Nonempty (G ≃* FundamentalGroup Space x) :=
  (StageLabels.fundamentalGroup x).map MulEquiv.symm

/-- Three generators suffice. -/
theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  Gates.fg_fundamentalGroup fundamentalGroup

/-- The conditional interchange has order two. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  have := nonempty
  exact Gates.not_torsionFree fundamentalGroup

attribute [local instance] StageLabels.pathConnected aspherical

/-- Integral homology in positive degrees is concentrated in degree one. -/
theorem homology : Nonempty (SingularHomology ℤ Space 1 ≃ₗ[ℤ] ℤ) ∧
    ∀ n, Subsingleton (SingularHomology ℤ Space (n + 2)) :=
  Gates.circle_homology fundamentalGroup

/-- The two nonzero homology groups are cyclic. -/
theorem finitelyGeneratedHomology : FinitelyGeneratedHomologySpace Space :=
  (Gates.homology_properties fundamentalGroup).1

/-- Both cyclic groups are infinite. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace Space :=
  (Gates.homology_properties fundamentalGroup).2

/-- The two nonzero Betti numbers cancel in the alternating sum. -/
theorem eulerZero : EulerCharacteristicZeroSpace Space :=
  CWComplexes.euler_of_circle_homology homology

end TopologyByExample.StageShiftLabels
