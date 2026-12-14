/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import TopologyByExample.Theorems.BinaryCW
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.FullParacompact
public import TopologyByExample.Theorems.ParacompactRealcompactness

/-!
# Non-realcompact paracompact spaces and measurable cardinals

A paracompact Hausdorff space whose cardinality lies below every measurable cardinal is
realcompact, and a discrete space is realcompact only if its cardinality lies below every
measurable cardinal. So a class of paracompact Hausdorff spaces that contains every discrete
space has a member that is not realcompact exactly when some set carries a countably complete
ultrafilter that is not principal, that is, exactly when a measurable cardinal exists.

This applies to the metrizable spaces, the completely metrizable spaces, the fully normal `T₁`
spaces and the CW-complexes.

## Main results

* `exists_not_realcompactSpace_iff_exists_not_belowMeasurable`: the general criterion.
* `exists_metrizableSpace_not_realcompactSpace_iff`,
  `exists_isCompletelyMetrizableSpace_not_realcompactSpace_iff`,
  `exists_fullyNormalSpace_not_realcompactSpace_iff`,
  `exists_cwComplexSpace_not_realcompactSpace_iff`: the four classes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

universe u

namespace TopologyByExample

/-- A class of paracompact Hausdorff spaces containing every discrete space has a member that is
not realcompact exactly when some set carries a countably complete ultrafilter that is not
principal. -/
theorem exists_not_realcompactSpace_iff_exists_not_belowMeasurable
    (P : ∀ (X : Type u) [TopologicalSpace X], Prop)
    (hdisc : ∀ (X : Type u) [TopologicalSpace X] [DiscreteTopology X], P X)
    (hpara : ∀ (X : Type u) [TopologicalSpace X], P X → T2Space X ∧ ParacompactSpace X) :
    (∃ (X : Type u) (_ : TopologicalSpace X), P X ∧ ¬RealcompactSpace X) ↔
      ∃ A : Type u, ¬BelowMeasurable A := by
  constructor
  · rintro ⟨X, _, hP, hX⟩
    obtain ⟨_, _⟩ := hpara X hP
    exact ⟨X, fun hB ↦ hX (realcompactSpace_of_paracompact_of_belowMeasurable hB)⟩
  · rintro ⟨A, hA⟩
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact ⟨A, ⊥, hdisc A, fun h ↦ hA (realcompactSpace_iff_belowMeasurable_of_discrete.1 h)⟩

/-- A metrizable space that is not realcompact exists exactly when a measurable cardinal does. -/
theorem exists_metrizableSpace_not_realcompactSpace_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X), MetrizableSpace X ∧ ¬RealcompactSpace X) ↔
      ∃ A : Type u, ¬BelowMeasurable A :=
  exists_not_realcompactSpace_iff_exists_not_belowMeasurable (fun X _ ↦ MetrizableSpace X)
    (fun _ _ _ ↦ inferInstance) fun X _ _ ↦ by
      let := metrizableSpaceMetric X
      exact ⟨inferInstance, inferInstance⟩

/-- A completely metrizable space that is not realcompact exists exactly when a measurable
cardinal does. -/
theorem exists_isCompletelyMetrizableSpace_not_realcompactSpace_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X),
      IsCompletelyMetrizableSpace X ∧ ¬RealcompactSpace X) ↔ ∃ A : Type u, ¬BelowMeasurable A :=
  exists_not_realcompactSpace_iff_exists_not_belowMeasurable
    (fun X _ ↦ IsCompletelyMetrizableSpace X)
    (fun _ _ _ ↦ inferInstance) fun X _ _ ↦ by
      let := upgradeIsCompletelyMetrizable X
      exact ⟨inferInstance, inferInstance⟩

/-- A fully normal `T₁` space that is not realcompact exists exactly when a measurable cardinal
does. -/
theorem exists_fullyNormalSpace_not_realcompactSpace_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X),
      (FullyT4Space X ∧ T1Space X) ∧ ¬RealcompactSpace X) ↔ ∃ A : Type u, ¬BelowMeasurable A :=
  exists_not_realcompactSpace_iff_exists_not_belowMeasurable
    (fun X _ ↦ FullyT4Space X ∧ T1Space X)
    (fun _ _ _ ↦ ⟨inferInstance, inferInstance⟩) fun _ _ ⟨_, _⟩ ↦
      ⟨inferInstance, FullyT4Space.paracompactSpace⟩

/-- A CW-complex that is not realcompact exists exactly when a measurable cardinal does. -/
theorem exists_cwComplexSpace_not_realcompactSpace_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X), CWComplexSpace X ∧ ¬RealcompactSpace X) ↔
      ∃ A : Type u, ¬BelowMeasurable A :=
  exists_not_realcompactSpace_iff_exists_not_belowMeasurable (fun X _ ↦ CWComplexSpace X)
    (fun _ _ _ ↦ CWComplexes.discrete_cwComplexSpace) fun _ _ _ ↦
      ⟨CWComplexes.cw_t2, CWComplexes.cw_paracompact⟩

end TopologyByExample
