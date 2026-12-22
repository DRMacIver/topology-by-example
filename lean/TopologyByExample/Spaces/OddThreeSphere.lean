/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PaintedLeaves
public import TopologyByExample.Theorems.ThreeSphereProduct
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SparseTwin031

/-!
# A finite model of the three-sphere with no singleton classes

Add two private leaves over each point of the two-pole extension of the nonzero
sign triples and distinguish the resulting points by odd multiplicities, all of
them at least three. No point is then closed or isolated.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OddThreeSphere

open CWComplexes
open ThreeSphere (Model)

/-- The first pole of the two-pole extension, a closed point. -/
abbrev origin : Model := .pole false

/-- Take distinct odd numbers of copies of the points, all at least three. -/
abbrev Space := PaintedLeaves.Space origin 1

theorem nonempty : Nonempty Space := PaintedLeaves.nonempty _ _

theorem finite : Finite Space := PaintedLeaves.finite _ _

theorem distinct : ClassSize.Distinct Space := PaintedLeaves.distinct _ _

theorem odd (x : Space) : Odd (Nat.card ↥{z : Space | Inseparable z x}) :=
  PaintedLeaves.odd _ _ x

theorem semiregular : SemiregularSpace Space := PaintedLeaves.semiregular _ _

theorem not_hasClosedPoint : ¬HasClosedPoint Space := PaintedLeaves.not_hasClosedPoint _ _

theorem not_hasIsolatedPoint : ¬HasIsolatedPoint Space := PaintedLeaves.not_hasIsolatedPoint _ _

/-- The space has the homotopy type of the two-pole extension of the sign triples. -/
theorem equiv : Nonempty (ContinuousMap.HomotopyEquiv Space Model) :=
  ⟨PaintedLeaves.equiv origin 1⟩

theorem simplyConnected : SimplyConnectedSpace Space := by
  have := ThreeSphere.simplyConnected
  exact equiv.some.simplyConnectedSpace_iff.mpr this

theorem torsionFree : TorsionFreeHomologySpace Space :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv equiv.some).mpr ThreeSphere.torsionFree

theorem eulerZero : EulerCharacteristicZeroSpace Space :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv equiv.some).mpr ThreeSphere.eulerZero

end TopologyByExample.OddThreeSphere
