/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompletelyNormalSequentialCompactness

/-!
# Extracting a sequentially discrete compact subspace

Take the closed points of the Kolmogorov quotient of an infinite compact
subspace. They form a compact T₁ space, which embeds in the original space.
If there is no injective convergent sequence, they cannot be finite, for
then the compact subspace would be sequentially compact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample

open CompactHausdorff

universe u

private theorem no_sequence_subspace {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : Y → X} (hf : IsEmbedding f) (h : ¬ HasNontrivialConvergentSequence X) :
    ¬ HasNontrivialConvergentSequence Y := by
  rintro ⟨⟨g, y, hi, ht⟩⟩
  exact h ⟨⟨f ∘ g, f y, hf.injective.comp hi, (hf.continuous.tendsto y).comp ht⟩⟩

/-- Every space with an infinite compact subset but no injective convergent
sequence contains an infinite compact sequentially discrete subspace. -/
public theorem exists_sequentiallyDiscrete_compact {X : Type u} [TopologicalSpace X]
    (ha : ¬ AnticompactSpace X) (hn : ¬ HasNontrivialConvergentSequence X) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (f : Y → X),
      IsEmbedding f ∧ CompactSpace Y ∧ Infinite Y ∧ SequentiallyDiscreteSpace Y := by
  have h : ∃ K : Set X, IsCompact K ∧ K.Infinite := by
    by_contra! h
    exact ha ⟨h⟩
  obtain ⟨K, hk, hi⟩ := h
  have := isCompact_iff_compactSpace.mp hk
  let Z := SeparationQuotient K
  let Y := {z : Z | IsClosed ({z} : Set Z)}
  have : T1Space Y := ⟨fun y ↦ by
    convert y.property.preimage (continuous_subtypeVal (p := fun z ↦ z ∈ Y)) using 1
    ext z
    simp [Subtype.ext_iff]⟩
  let f : Y → X := Subtype.val ∘ KolmogorovQuotient.mkSection ∘ Subtype.val
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp
    (KolmogorovQuotient.isEmbedding_mkSection.comp IsEmbedding.subtypeVal)
  have : CompactSpace Y := isCompact_iff_compactSpace.mp (isCompact_closedPoints Z)
  refine ⟨Y, inferInstance, f, hf, inferInstance, ?_,
    not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete (no_sequence_subspace hf hn)⟩
  apply not_finite_iff_infinite.mp
  intro _
  have : SeqCompactSpace K :=
    KolmogorovQuotient.seqCompactSpace_iff.mp (seqCompactSpace_of_closedPoints Z)
  exact hi (finite_coe_iff.mp (finite_of_seqCompact_not_hasNontrivialConvergentSequence
    (no_sequence_subspace (f := (Subtype.val : K → X)) IsEmbedding.subtypeVal hn)))

/-- A scattered space with no injective convergent sequence is anticompact. -/
public theorem anticompact_of_scattered_of_no_sequence {X : Type u} [TopologicalSpace X]
    [ScatteredSpace X] (hn : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X := by
  by_contra ha
  obtain ⟨Y, t, f, hf, hc, hi, hs⟩ := exists_sequentiallyDiscrete_compact ha hn
  have : ScatteredSpace Y := ScatteredSpace.of_injective hf.injective hf.continuous
  exact not_finite_iff_infinite.mpr hi
    SequentiallyDiscreteSpace.finite_of_compactSpace_of_scatteredSpace

/-- If closed sets are Gδ, the absence of injective convergent sequences
forces anticompactness. -/
public theorem anticompact_of_gdelta_of_no_sequence {X : Type u} [TopologicalSpace X]
    [GDeltaSpace X] (hn : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X := by
  by_contra ha
  obtain ⟨Y, t, f, hf, hc, hi, hs⟩ := exists_sequentiallyDiscrete_compact ha hn
  have : GDeltaSpace Y := GDeltaSpace.of_isInducing hf.isInducing
  have : AnticompactSpace Y := SequentiallyDiscreteSpace.anticompactSpace_of_gdeltaSpace
  exact infinite_univ (AnticompactSpace.finite_of_isCompact (univ : Set Y) isCompact_univ)

end TopologyByExample
