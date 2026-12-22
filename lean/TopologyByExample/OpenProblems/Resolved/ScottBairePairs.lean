/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DomainProfiles
import TopologyByExample.Operators.SmythPowerdomain
import TopologyByExample.Operators.SparseTwin001
import TopologyByExample.Operators.SparseTwin002
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# Changing the Baire property of uncountable coherent Scott spaces

The closed extension has an isolated dense point. In the other direction a sum with
the Smyth powerdomain of the rationals has a non-Baire open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ScottBairePairs

open DomainProfiles

private theorem sum_properties (X : Type) [TopologicalSpace X] [T0Space X] [DSpace X]
    [ScottTopologySpace X] [CoherentSpace X] [FirstCountableTopology X]
    (hw : ¬WellFilteredSpace X) (hk : ¬CoreCompactSpace X) (hc : ¬CompactSpace X)
    (ht : ¬TDSpace X) (hu : ¬Countable X) :
    let Y := X ⊕ SmythPowerdomain ℚ
    T0Space Y ∧ DSpace Y ∧ ¬WellFilteredSpace Y ∧ ScottTopologySpace Y ∧
    ¬CoreCompactSpace Y ∧ ¬CompactSpace Y ∧ CoherentSpace Y ∧ FirstCountableTopology Y ∧
    (SecondCountableTopology Y ↔ SecondCountableTopology X) ∧
    ¬BaireSpace Y ∧ ¬TDSpace Y ∧ ¬Countable Y := by
  have : T0Space (SmythPowerdomain ℚ) := SmythPowerdomain.t0Space
  have : WellFilteredSpace (SmythPowerdomain ℚ) :=
    SmythPowerdomain.wellFilteredSpace inferInstance inferInstance
  have : DSpace (SmythPowerdomain ℚ) := dSpace_of_wellFilteredSpace
  have : ScottTopologySpace (SmythPowerdomain ℚ) := SmythPowerdomain.scottTopologySpace_metric
  have : CoherentSpace (SmythPowerdomain ℚ) := SmythPowerdomain.coherentSpace
  have : SecondCountableTopology (SmythPowerdomain ℚ) := SmythPowerdomain.secondCountableTopology
  exact ⟨inferInstance, inferInstance, fun h ↦ hw (wellFilteredSpace_sum_iff.mp h).1,
    inferInstance, fun h ↦ hk (coreCompactSpace_sum_iff.mp h).1,
    fun h ↦ hc (compactSpace_sum_iff.mp h).1, inferInstance, inferInstance,
    ⟨fun h ↦ (secondCountableTopology_sum_iff.mp h).1, fun _ ↦ inferInstance⟩,
    fun _ ↦ SmythPowerdomain.not_baireSpace (IsOpenEmbedding.inr (X := X)).baireSpace,
    fun h ↦ ht (tdSpace_sum_iff.mp h).1, fun h ↦ hu (countable_sum_iff.mp h).1⟩

/-- TBE-OP-6111 and TBE-OP-6110 are equivalent without second countability. -/
theorem firstCountableScott_iff :
    DomainProfile00001000100000010000101 ↔ DomainProfile00001000100000010000100 := by
  constructor
  · rintro ⟨X, t, h0, hd, hw, hs, hk, hc, ho, hf, hn, -, ht, hu⟩
    obtain ⟨a, b, c, d, e, f, g, i, j, k⟩ := sum_properties X hw hk hc ht hu
    exact ⟨X ⊕ SmythPowerdomain ℚ, inferInstance, a, b, c, d, e, f, g, i, mt j.mp hn, k⟩
  · rintro ⟨X, t, h0, hd, hw, hs, hk, hc, ho, hf, hn, -, ht, hu⟩
    exact ⟨ClosedExtension X, inferInstance, inferInstance, inferInstance,
      mt ClosedExtension.wellFilteredSpace_iff.mp hw, ClosedExtension.scottTopologySpace_of_dSpace,
      mt ClosedExtension.coreCompactSpace_iff.mp hk, mt ClosedExtension.compactSpace_iff.mp hc,
      inferInstance, inferInstance, mt ClosedExtension.secondCountableTopology_iff.mp hn,
      inferInstance, mt ClosedExtension.tdSpace_iff.mp ht, mt ClosedExtension.countable_iff.mp hu⟩

/-- TBE-OP-6113 and TBE-OP-6112 are equivalent with second countability. -/
theorem secondCountableScott_iff :
    DomainProfile00001000100000010000111 ↔ DomainProfile00001000100000010000110 := by
  constructor
  · rintro ⟨X, t, h0, hd, hw, hs, hk, hc, ho, hn, -, ht, hu, hf⟩
    obtain ⟨a, b, c, d, e, f, g, i, j, k, l, m⟩ := sum_properties X hw hk hc ht hu
    exact ⟨X ⊕ SmythPowerdomain ℚ, inferInstance, a, b, c, d, e, f, g, j.mpr hn, k, l, m, i⟩
  · rintro ⟨X, t, h0, hd, hw, hs, hk, hc, ho, hn, -, ht, hu, hf⟩
    exact ⟨ClosedExtension X, inferInstance, inferInstance, inferInstance,
      mt ClosedExtension.wellFilteredSpace_iff.mp hw, ClosedExtension.scottTopologySpace_of_dSpace,
      mt ClosedExtension.coreCompactSpace_iff.mp hk, mt ClosedExtension.compactSpace_iff.mp hc,
      inferInstance, inferInstance, inferInstance, mt ClosedExtension.tdSpace_iff.mp ht,
      mt ClosedExtension.countable_iff.mp hu, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.ScottBairePairs
