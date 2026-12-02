/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StoneFactors
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.FullNormality
public import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Stone's criterion for arbitrary products of metrizable spaces

A product of nonempty metrizable spaces is normal exactly when only countably
many factors are noncompact. Under this condition the product is paracompact
and fully T4: split off the compact factors and use the metrizable countable
product for the remaining factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {ι : Type*} (X : ι → Type*) [∀ i, TopologicalSpace (X i)]
  [∀ i, MetrizableSpace (X i)]

/-- Countably many noncompact metrizable factors suffice for paracompactness of the product. -/
theorem paracompactSpace_pi_of_countable_noncompact
    (hc : {i | ¬CompactSpace (X i)}.Countable) : ParacompactSpace (∀ i, X i) := by
  classical
  let B : Set ι := {i | ¬CompactSpace (X i)}
  let : Countable B := hc.to_subtype
  let (i : {i // i ∉ B}) : CompactSpace (X i) := by
    have hi : ¬¬CompactSpace (X i) := i.property
    exact not_not.1 hi
  let := TopologicalSpace.metrizableSpaceMetric (∀ i : B, X i)
  let e := Homeomorph.piEquivPiSubtypeProd (fun i ↦ i ∈ B) X
  exact e.paracompactSpace_iff.2 inferInstance

/-- In the metrizable case, the factor obstruction is countability of the noncompact factors. -/
theorem countable_noncompact_factors_of_normal_pi
    [∀ i, Nonempty (X i)] [NormalSpace (∀ i, X i)] :
    {i | ¬CompactSpace (X i)}.Countable := by
  apply (countable_non_countablyCompact_factors_of_normal_pi X).mono
  intro i hi hcc
  let := hcc
  let := TopologicalSpace.metrizableSpaceMetric (X i)
  exact hi compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- Stone's normality criterion for products of nonempty metrizable spaces. -/
theorem normalSpace_pi_iff_countable_noncompact [∀ i, Nonempty (X i)] :
    NormalSpace (∀ i, X i) ↔ {i | ¬CompactSpace (X i)}.Countable := by
  constructor
  · intro h
    exact countable_noncompact_factors_of_normal_pi X
  · intro h
    let := paracompactSpace_pi_of_countable_noncompact X h
    infer_instance

/-- Stone's paracompactness criterion for products of nonempty metrizable spaces. -/
theorem paracompactSpace_pi_iff_countable_noncompact [∀ i, Nonempty (X i)] :
    ParacompactSpace (∀ i, X i) ↔ {i | ¬CompactSpace (X i)}.Countable := by
  constructor
  · intro h
    exact countable_noncompact_factors_of_normal_pi X
  · exact paracompactSpace_pi_of_countable_noncompact X

/-- The same factor criterion characterizes the full T4 covering property. -/
theorem fullyT4Space_pi_iff_countable_noncompact [∀ i, Nonempty (X i)] :
    FullyT4Space (∀ i, X i) ↔ {i | ¬CompactSpace (X i)}.Countable := by
  constructor
  · intro h
    exact countable_noncompact_factors_of_normal_pi X
  · intro h
    let := paracompactSpace_pi_of_countable_noncompact X h
    exact fullyT4Space_of_normalSpace_of_paracompactSpace

end TopologyByExample
