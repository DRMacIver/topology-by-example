/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalArgumentLifts
public import TopologyByExample.Theorems.DendriteLocal
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Continuous arguments on one-dimensional spaces

On a normal Hausdorff space of covering dimension at most one,
every embedded circle is a retract. Consequently a neighbourhood
on which all global circle-valued maps have continuous arguments
cannot contain a circle. This gives a converse to the lifting criterion
for semilocal simple connectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [DimAtMostOneSpace X]

section Normal

variable [T2Space X] [NormalSpace X]

/-- In covering dimension at most one a common argument neighbourhood
is free of simple closed curves. -/
theorem noSimpleClosedCurve_of_arguments {U : Set X}
    (h : ∀ f : C(X, Circle), ∃ u : C(U, ℝ), ∀ z : U, Circle.exp (u z) = f z) :
    NoSimpleClosedCurve U := by
  intro e he
  let f := (ContinuousMap.subtypeVal U).comp e
  obtain ⟨r, hr⟩ := PolishSpaces.circle_extension
    (f.continuous.isClosedEmbedding (Subtype.val_injective.comp he)) (ContinuousMap.id Circle)
  obtain ⟨u, hu⟩ := h r
  apply one_ne_zero (α := ℤ)
  refine eq_zero_of_exp_eq_zpow (u.comp e) fun z ↦ ?_
  rw [zpow_one]
  exact (hu (e z)).trans (hr z)

/-- Circle-valued maps detect arbitrarily small circles. -/
theorem HasLocalArguments.local_no_circle (h : HasLocalArguments X) :
    ∀ x : X, ∃ U ∈ 𝓝 x, NoSimpleClosedCurve U := by
  intro x
  obtain ⟨U, hu, hp⟩ := h x
  exact ⟨U, hu, noSimpleClosedCurve_of_arguments hp⟩

/-- Common argument neighbourhoods imply semilocal simple connectivity
even in the absence of local path connectedness. -/
theorem HasLocalArguments.semiSimple (h : HasLocalArguments X) :
    LocalHomotopy.SemiSimple X :=
  LocalHomotopy.semiSimple_of_local_no_circle h.local_no_circle

/-- For locally path connected normal Hausdorff spaces of dimension at most
one the lifting condition characterises semilocal simple connectivity. -/
theorem hasLocalArguments_iff_semiSimple [LocallyPathConnectedSpace X] :
    HasLocalArguments X ↔ LocalHomotopy.SemiSimple X :=
  ⟨HasLocalArguments.semiSimple, hasLocalArguments_of_semiSimple⟩

end Normal

/-- On locally path connected separable metrisable curves the same
condition characterises local contractibility. -/
theorem hasLocalArguments_iff_localContractible [MetrizableSpace X]
    [SeparableSpace X] [LocallyPathConnectedSpace X] :
    HasLocalArguments X ↔ LocalHomotopy.LocalContractible X :=
  ⟨fun h ↦ LocalHomotopy.localContractible_of_local_no_circle h.local_no_circle,
    fun h ↦ hasLocalArguments_of_semiContractible
      (LocalHomotopy.semi_of_weak (LocalHomotopy.weak_of_local h))⟩

end TopologyByExample
