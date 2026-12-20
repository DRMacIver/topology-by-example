/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiftHull.Examples
public import TopologyByExample.Operators.CofiniteLayer
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.DomainTheorySpaces
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.EngelkingIntegration

/-!
# Compactness, category and separation for the lift construction

A cofinite point controls compactness. The cofinite layer from the construction
directed by Deklan Webster controls category. A sum with a short Scott chain
then adjusts the separation axioms without changing either choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.LiftHull

private theorem compact_choice (k : Prop) :
    ∃ (X : Type) (_ : TopologicalSpace X), T1Space X ∧ CoherentSpace X ∧ CoreCompactSpace X ∧
      ¬ LocallyCompactSpace X ∧ ¬ FirstCountableTopology X ∧ ¬ Countable X ∧
      (CompactSpace X ↔ k) ∧ ¬ BaireSpace X := by
  by_cases h : k
  · exact ⟨CofinitePoint Point, inferInstance, CofinitePoint.t1Space_iff.mpr inferInstance,
      compact_coherent, CofinitePoint.coreCompactSpace_iff.mpr inferInstance,
      fun hl ↦ not_locallyCompactSpace (CofinitePoint.locallyCompactSpace_iff.mp hl),
      fun hf ↦ not_firstCountable (CofinitePoint.reflectFirstCountable hf),
      fun hc ↦ not_countable (CofinitePoint.countable_iff.mp hc),
      iff_of_true CofinitePoint.compactSpace h,
      fun hb ↦ not_baireSpace (CofinitePoint.baireSpace_iff.mp hb)⟩
  exact ⟨Point, inferInstance, inferInstance, coherent, inferInstance, not_locallyCompactSpace,
    not_firstCountable, not_countable, iff_of_false not_compactSpace h, not_baireSpace⟩

/-- Independently prescribe compactness and the Baire property among coherent
core-compact T₁ spaces failing local compactness. -/
theorem prescribe (k b : Prop) :
    ∃ (X : Type) (_ : TopologicalSpace X), T1Space X ∧ CoherentSpace X ∧ CoreCompactSpace X ∧
      ¬ LocallyCompactSpace X ∧ ¬ FirstCountableTopology X ∧ ¬ Countable X ∧
      (CompactSpace X ↔ k) ∧ (BaireSpace X ↔ b) := by
  obtain ⟨X, t, ht, hc, hr, hl, hf, hn, hk, hb⟩ := compact_choice k
  by_cases h : b
  · exact ⟨CofiniteLayer X ℝ, inferInstance, inferInstance, inferInstance, inferInstance,
      CofiniteLayer.not_locallyCompact hl, CofiniteLayer.not_first hf,
      CofiniteLayer.not_countable_ext hn, CofiniteLayer.compactSpace_iff.trans hk,
      iff_of_true CofiniteLayer.baire h⟩
  exact ⟨X, t, ht, hc, hr, hl, hf, hn, hk, iff_of_false hb h⟩

private theorem chain_choice (d : Prop) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T0Space Y ∧ ¬ T1Space Y ∧ DSpace Y ∧
      CoherentSpace Y ∧ CoreCompactSpace Y ∧ CompactSpace Y ∧ BaireSpace Y ∧ (TDSpace Y ↔ d) := by
  by_cases h : d
  · have : TDSpace Unit := tdSpace_of_t1Space
    have : DSpace Unit := dSpace_of_t1Space
    have : CoherentSpace Unit := coherentSpace_of_noetherianSpace
    have : CoreCompactSpace Unit := coreCompactSpace_of_locallyCompactSpace
    exact ⟨OpenExtension Unit, inferInstance, inferInstance, OpenExtension.not_t1Space,
      inferInstance, inferInstance, inferInstance, inferInstance,
      OpenExtension.baireSpace_iff.mpr inferInstance, iff_of_true inferInstance h⟩
  exact ⟨NatTopScottSpace, inferInstance, inferInstance, NatTopScottSpace.not_t1Space,
    inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    iff_of_false NatTopScottSpace.not_tdSpace h⟩

/-- Among non-T₁ examples one may also choose whether singletons are locally closed. -/
theorem prescribe_non_t1 (d k b : Prop) :
    ∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ ¬ T1Space X ∧ DSpace X ∧
      CoherentSpace X ∧ CoreCompactSpace X ∧ ¬ LocallyCompactSpace X ∧
      ¬ ScottTopologySpace X ∧ ¬ FirstCountableTopology X ∧ ¬ Countable X ∧
      (TDSpace X ↔ d) ∧ (CompactSpace X ↔ k) ∧ (BaireSpace X ↔ b) := by
  obtain ⟨X, t, ht, hc, hr, hl, hf, hn, hk, hb⟩ := prescribe k b
  obtain ⟨Y, u, h₀, h₁, hd, hy, hz, hm, hp, he⟩ := chain_choice d
  have : TDSpace X := tdSpace_of_t1Space
  have : DSpace X := dSpace_of_t1Space
  refine ⟨X ⊕ Y, inferInstance, inferInstance, fun h ↦ h₁ (t1Space_sum_iff.mp h).2,
    inferInstance, inferInstance, inferInstance, fun h ↦ hl (locallyCompactSpace_sum_iff.mp h).1,
    ?_, fun h ↦ hf (firstCountableTopology_sum_iff.mp h).1,
    fun h ↦ hn (countable_sum_iff.mp h).1, tdSpace_sum_iff.trans ?_,
    compactSpace_sum_iff.trans ?_, baireSpace_sum_iff.trans ?_⟩
  · intro h
    have := (scottTopologySpace_sum_iff.mp h).1
    have : AlexandrovDiscrete X := alexandrovDiscrete_of_tdSpace_of_scott
    exact hl inferInstance
  · exact (and_iff_right (inferInstance : TDSpace X)).trans he
  · exact (and_iff_left hm).trans hk
  · exact (and_iff_left hp).trans hb

end TopologyByExample.LiftHull
