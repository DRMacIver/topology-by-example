/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertTorus.Space
public import TopologyByExample.Theorems.TwistedTorus.Assemble
public import TopologyByExample.Theorems.TwistedTorus.Diagonal
public import TopologyByExample.Theorems.TwistedTorus.Charts
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.LeafBundle024

/-!
# The nine-dimensional total space

The lifted disks and cube slices give the compact CW structure.
Euclidean charts give homogeneity, and translation by the diagonal
class moves every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SeifertTorus

open FinitePoset.SmallOrders CWComplexes TwistedTorus

private theorem cells : CWComplexSpace Space ∧ CompactSpace Space ∧
    EulerCharacteristicZeroSpace Space := by
  have := Seifert.cw
  have := Seifert.compact
  exact assemble action baseCover Seifert.euler

/-- The bundle is a CW complex. -/
theorem cw : CWComplexSpace Space := cells.1

theorem compact : CompactSpace Space := cells.2.1

theorem euler : EulerCharacteristicZeroSpace Space := cells.2.2

/-- Three base coordinates and six fibre coordinates. -/
theorem chart (z : Space) : LocalModels.At z (Fin 9 → ℝ) :=
  bundle_chart (n := 6) action baseCover Seifert.euclidean z

theorem fixed : LocalModels.Fixed false Space := ⟨9, chart⟩

theorem homogeneous : HomogeneousSpace Space := by
  have := pathConnected
  have := cw.t2
  exact LocalModels.homogeneous fixed

/-- The homeomorphism induced by translation by one seventh in each coordinate. -/
def rotation : Space ≃ₜ Space := motion action diagonal diagonal_compatible

theorem rotation_ne (z : Space) : rotation z ≠ z := by
  have := baseCover.isCancelSMul
  exact motion_ne action diagonal diagonal_compatible diagonal_nonintegral z

theorem no_fixed : ¬ HomeomorphismFixedPointProperty Space := by
  have := baseCover.isCancelSMul
  exact no_hfpp action

theorem nontrivial : Nontrivial Space := ⟨rotation origin, origin, rotation_ne origin⟩

end TopologyByExample.SeifertTorus
