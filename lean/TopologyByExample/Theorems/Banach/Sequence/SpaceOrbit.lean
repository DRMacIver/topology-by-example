/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.AxesOrbit
public import TopologyByExample.Theorems.Banach.Sequence.Isometries
import TopologyByExample.Theorems.Banach.Sequence.Fubini

/-!
# Unequal exponents and equinormality of the isometry action

The unit sphere of real ℓᵖ on any infinite set fails the
separation condition for its full linear isometry group when
1 ≤ p ≤ ∞ and p ≠ 2. The same holds for real c₀.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped lp ENNReal ZeroAtInfty

namespace TopologyByExample.Banach

open scoped Oscillation.Strong

variable {ι : Type*} {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- Coordinate transpositions preserve every ℓᵖ norm. -/
theorem isSwapInvariant_lp : (lpAxes ι p).IsSwapInvariant := by
  classical
  by_cases hp : p = ∞
  · subst p
    exact maxNorm_lp.isSwapInvariant
  intro i j x
  have he : (lpAxes ι p).transpose i j x = lpReindexIsometry hp (Equiv.swap i j) x :=
    (lpAxes ι p).separates fun k ↦ (lpAxes ι p).coord_transpose i j k x
  rw [he, LinearIsometryEquiv.norm_map]

variable [Infinite ι]

/-- For arbitrary infinite index sets, closed sets with disjoint
saturations under the full linear isometry group of ℓᵖ need not
admit right-uniformly continuous separators. -/
theorem hasInseparableClosedSets_lp (h₂ : p ≠ 2) :
    HasInseparableClosedSets (sphereIsometryAction (E := ℓ^p(ι, ℝ))) :=
  Axes.hasInseparableClosedSets isSwapInvariant_lp (preservesAxes_lp h₂)

/-- The supremum norm on the space of null families gives the same
failure of separation on its unit sphere. -/
theorem hasInseparableClosedSets_c0 [TopologicalSpace ι] [DiscreteTopology ι] :
    HasInseparableClosedSets (sphereIsometryAction (E := C₀(ι, ℝ))) :=
  Axes.hasInseparableClosedSets maxNorm_c0.isSwapInvariant
    (maxNorm_c0.preservesAxes maxNorm_c0)

end TopologyByExample.Banach
