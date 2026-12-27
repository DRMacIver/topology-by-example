/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Counterexample
public import TopologyByExample.Spaces.GateSpace.Puncture
public import TopologyByExample.Spaces.GateRigid.Polish
public import TopologyByExample.Spaces.GateSpace.Polish
public import TopologyByExample.Theorems.UnstablePointSources
public import TopologyByExample.Theorems.HaverSums
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Menger and countable-dimensional tests of the punctured gate space

Removing the apex of the Polish gate space gives a weakly contractible
Polish space which does not contract. In fact all maps to it from a
Menger space, or from a space mapping properly into a normal paracompact
space with property C, are nullhomotopic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Gate

open scoped unitInterval NNReal

open GateSpace GateRigid UnstablePoint CoverGames


/-- The model with the apex removed. -/
abbrev Puncture := Punctured (apex projection)

/-- The whole model is Polish. -/
theorem model_polish : PolishSpace Model := polish projection

/-- Removing the apex leaves a Polish space. -/
theorem puncture_polish : PolishSpace Puncture := polish_puncture projection

/-- Radial scaling contracts the model. -/
theorem model_contractible : ContractibleSpace Model := contractible projection

/-- There is a tip distinct from the apex. -/
theorem model_nontrivial : Nontrivial Model :=
  ⟨tip projection (sectionMap 0), apex projection, tip_ne_apex _ _⟩

/-- The punctured model is nonempty. -/
theorem puncture_nonempty : Nonempty Puncture :=
  ⟨⟨tip projection (sectionMap 0), tip_ne_apex _ _⟩⟩

/-- The punctured model is weakly contractible. -/
theorem puncture_weak : LocalHomotopy.WeakContractible Puncture := weak projection

/-- A contraction of the punctured model would supply an impossible crossing. -/
theorem puncture_not_contractible : ¬ContractibleSpace Puncture :=
  fun h ↦ not_instantPush ((GateSpace.instantPush_iff projection).mpr h)

variable {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
  [ParacompactSpace Z] [NormalSpace Z]

/-- Every map from a Menger space to the punctured model contracts. -/
theorem nullhomotopic_of_menger (h : Wins .point .fin .sequence Y)
    (f : C(Y, Puncture)) : f.Nullhomotopic := by
  let := metrizableSpaceMetric Model
  have := model_contractible
  have := puncture_nonempty
  exact (counterexample.1.cylinder_of_menger h).nullhomotopic f

/-- A proper map into a normal paracompact space with property C suffices
to contract every map into the punctured model. -/
theorem nullhomotopic_of_proper (hc : HasPropertyC Z) {p : Y → Z} (hp : IsProperMap p)
    (f : C(Y, Puncture)) : f.Nullhomotopic := by
  let := metrizableSpaceMetric Model
  have := model_contractible
  have := puncture_nonempty
  exact (counterexample.1.cylinder_of_proper_propertyC hc hp).nullhomotopic f

/-- Maps from second countable countable-dimensional metrizable spaces contract. -/
theorem nullhomotopic_of_countableDimensional [MetrizableSpace Y] [SecondCountableTopology Y]
    [CountableDimensionalSpace Y] (f : C(Y, Puncture)) : f.Nullhomotopic := by
  let := metrizableSpaceMetric Y
  exact nullhomotopic_of_proper HasPropertyC.of_countableDimensional isProperMap_id f


/-- The punctured model admits no proper map into any normal paracompact
space with property C. -/
theorem puncture_no_proper (hc : HasPropertyC Z) (p : Puncture → Z) : ¬IsProperMap p :=
  fun hp ↦ puncture_not_contractible ((contractible_iff_id_nullhomotopic _).mpr
    (nullhomotopic_of_proper hc hp (ContinuousMap.id _)))

/-- The punctured model is not Menger. -/
theorem puncture_not_menger : ¬Wins .point .fin .sequence Puncture :=
  fun h ↦ puncture_not_contractible ((contractible_iff_id_nullhomotopic _).mpr
    (nullhomotopic_of_menger h (ContinuousMap.id _)))

/-- The punctured model does not have property C. -/
theorem puncture_not_propertyC : ¬HasPropertyC Puncture :=
  fun h ↦ puncture_no_proper h _ isProperMap_id

/-- The punctured model is not countable-dimensional. -/
theorem puncture_not_countableDimensional : ¬CountableDimensionalSpace Puncture :=
  fun _ ↦ puncture_not_contractible ((contractible_iff_id_nullhomotopic _).mpr
    (nullhomotopic_of_countableDimensional (ContinuousMap.id _)))

/-- The punctured model is not locally compact. -/
theorem puncture_not_locallyCompact : ¬LocallyCompactSpace Puncture := by
  let := metrizableSpaceMetric Model
  intro h
  exact not_instantPush (smallPushes_iff_instantPush_of_locallyCompact_compl.mp counterexample.1)

/-- No neighbourhood of the apex is Menger. -/
theorem no_menger_nhds {K : Set Model} (hk : K ∈ 𝓝 (apex projection)) :
    ¬Wins .point .fin .sequence K := by
  let := metrizableSpaceMetric Model
  exact counterexample.1.no_menger_nhds not_instantPush hk


/-- No neighbourhood of the apex maps properly into a normal paracompact
space with property C. -/
theorem no_proper_nhds {K : Set Model} (hk : K ∈ 𝓝 (apex projection))
    (hc : HasPropertyC Z) (p : K → Z) : ¬IsProperMap p := by
  let := metrizableSpaceMetric Model
  exact counterexample.1.no_proper_propertyC_nhds not_instantPush hk hc p

/-- The whole model is not Menger. -/
theorem model_not_menger : ¬Wins .point .fin .sequence Model := by
  let := metrizableSpaceMetric Model
  exact fun h ↦ not_instantPush
    (instantPush_iff_cylinder.mpr (counterexample.1.cylinder_of_menger h))

/-- The whole model does not have property C. -/
theorem model_not_propertyC : ¬HasPropertyC Model := by
  let := metrizableSpaceMetric Model
  exact fun h ↦ not_instantPush (instantPush_iff_cylinder.mpr
    (counterexample.1.cylinder_of_proper_propertyC h isProperMap_id))

/-- The whole model is not countable-dimensional. -/
theorem model_not_countableDimensional : ¬CountableDimensionalSpace Model := by
  let := metrizableSpaceMetric Model
  intro h
  exact model_not_propertyC HasPropertyC.of_countableDimensional

end TopologyByExample.Gate
