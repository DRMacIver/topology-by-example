/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.Resolved.LeastUniverse
public import TopologyByExample.OpenProblems.Resolved.SupercompactMeasurable
import TopologyByExample.Theorems.ParacompactRealcompactness
import TopologyByExample.OpenProblems.Resolved.MeasurableUniverse

/-!
# Realcompactness of discrete spaces and measurable cardinals (TBE-OP-4886)

Every discrete space is realcompact if and only if no set carries a nonprincipal countably complete
ultrafilter, that is, if and only if there is no measurable cardinal (Mackey, Ulam, Shirota).

* If there is no Grothendieck universe, then every discrete space is realcompact. It is consistent
  with ZFC that there is no Grothendieck universe.
* If there is a supercompact cardinal, then some discrete space is not realcompact. The existence of
  a supercompact cardinal is consistent relative to a model with a supercompact cardinal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.MeasurableIndependence

open Forcing LeastUniverse MeasurableUniverse SupercompactMeasurable

/-- Discrete spaces are realcompact if and only if no set carries a nonprincipal countably complete
ultrafilter. -/
theorem discreteSpacesRealcompact_iff :
    FrontierMined.DiscreteSpacesRealcompact ↔ ∀ A : Type, BelowMeasurable A := by
  constructor
  · intro h A
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact realcompactSpace_iff_belowMeasurable_of_discrete.mp (h A this)
  · intro h X _ _
    exact realcompactSpace_iff_belowMeasurable_of_discrete.mpr (h X)

/-- Without Grothendieck universes there is no measurable cardinal. -/
theorem belowMeasurable_of_noUniverse (h : ¬∃ U : ZFSet.{0}, IsUniverseIn univ U) (A : Type) :
    BelowMeasurable A := by
  by_contra hA
  exact h (exists_universe hA)

/-- TBE-OP-4886, positive side: without Grothendieck universes every discrete space is
realcompact. -/
theorem op4886_of_noUniverse :
    (¬∃ U : ZFSet.{0}, IsUniverseIn univ U) → FrontierMined.DiscreteSpacesRealcompact :=
  fun h ↦ discreteSpacesRealcompact_iff.mpr (belowMeasurable_of_noUniverse h)

/-- TBE-OP-4886, negative side: with a supercompact cardinal some discrete space is not
realcompact. -/
theorem op4886_not_of_supercompact :
    (∃ κ : ZFSet.{0}, IsSupercompactIn univ κ) → ¬FrontierMined.DiscreteSpacesRealcompact := by
  rintro ⟨κ, hκ⟩ h
  obtain ⟨A, hA⟩ := exists_not_belowMeasurable hκ
  exact hA (discreteSpacesRealcompact_iff.mp h A)

end TopologyByExample.OpenProblems.Resolved.MeasurableIndependence
