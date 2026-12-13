/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.Spaces.ClopenTransversalSeed
import TopologyByExample.Spaces.RSWPol
import TopologyByExample.Theorems.BiconnectedProducts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CompactBiconnectedObstructions
import TopologyByExample.Theorems.PolishSpacesOperators2

/-!
# Large dimension with a dispersion point, and punctiform squares

Following Lucas Wiman's solution of TBE-OP-4922, collapse the product of a clopen
transversal with a totally disconnected Polish space. The complement of the apex
still contains a copy of the second factor. For the Rubin–Schori–Walsh space this
alone rules out countable dimension. Squaring the resulting connected punctiform
space retains punctiformity while ruling out every countable dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.DispersionSweep

open PolishSpaces FrontierMined

open ClosedSetMetricCollapse in
private theorem embedInCollapse {Y Z : Type} [TopologicalSpace Y]
    [PolishSpace Y] [TotallyDisconnectedSpace Y] [TopologicalSpace Z] [PolishSpace Z]
    [TotallyDisconnectedSpace Z] (z : Z) {T : Set Y} (hT : IsClosed T)
    {b : Y} (hb : b ∉ T) (hit : ∀ U : Set Y, IsClopen U → U.Nonempty → (U ∩ T).Nonempty) :
    ∃ (X : Type) (_ : TopologicalSpace X), PolishSpace X ∧ HasDispersionPoint X ∧
      ∃ f : Z → X, IsEmbedding f := by
  let : MetricSpace Y := completelyMetrizableMetric Y
  let : CompleteSpace Y := complete_completelyMetrizableMetric Y
  let : MetricSpace Z := completelyMetrizableMetric Z
  let : CompleteSpace Z := complete_completelyMetrizableMetric Z
  let S : Set (Y × Z) := Prod.fst ⁻¹' T
  obtain ⟨t, -, ht⟩ := hit univ isClopen_univ ⟨b, trivial⟩
  have hS : S.Nonempty := ⟨(t, z), ht⟩
  have hc : IsClosed S := hT.preimage continuous_fst
  refine ⟨Space S, inferInstance, polishSpace S hS,
    hasDispersionPoint_of_transversal S hc hS ?_, ?_⟩
  · rintro U hU ⟨⟨y, w⟩, hy⟩
    have hw : Continuous (fun x : Y ↦ (x, w)) := continuous_id.prodMk continuous_const
    obtain ⟨a, ha, haT⟩ := hit _ (hU.preimage hw) ⟨y, hy⟩
    exact ⟨(a, w), ha, haT⟩
  · let f : Z → (Sᶜ : Set (Y × Z)) := fun w ↦ ⟨(b, w), hb⟩
    have hf : IsEmbedding f := IsEmbedding.subtypeVal.of_comp_iff.mp (isEmbedding_prodMkRight b)
    exact ⟨_, IsEmbedding.subtypeVal.comp ((punctureHomeomorph S hc hS).isEmbedding.comp hf)⟩

/-- Every nonempty totally disconnected Polish space embeds in a Polish space
with a dispersion point. -/
public theorem exists_embedding_dispersion {Z : Type} [TopologicalSpace Z] [PolishSpace Z]
    [TotallyDisconnectedSpace Z] [Nonempty Z] :
    ∃ (X : Type) (_ : TopologicalSpace X), PolishSpace X ∧ HasDispersionPoint X ∧
      ∃ f : Z → X, IsEmbedding f := by
  obtain ⟨z⟩ := ‹Nonempty Z›
  exact embedInCollapse z ClopenTransversalSeed.isCompact_transversal.isClosed
    ClopenTransversalSeed.boundary_notMem_transversal
    (fun _ ↦ ClopenTransversalSeed.clopen_meets_transversal)

private theorem large :
    ∃ (X : Type) (_ : TopologicalSpace X), PolishSpace X ∧ HasDispersionPoint X ∧
      ¬CountableDimensionalSpace X := by
  let := rswSpace_completelyMetrizable
  let := rswSpace_totallyDisconnected
  obtain ⟨z, -⟩ := rswSpace_hasIsolatedPoint.exists_isOpen_singleton
  let : Nonempty RSWSpace := ⟨z⟩
  obtain ⟨X, t, hp, hd, f, hf⟩ := exists_embedding_dispersion (Z := RSWSpace)
  exact ⟨X, t, hp, hd, fun _ ↦
    rswSpace_not_countableDimensional (countableDimensionalSpace_of_isEmbedding hf)⟩

variable {X : Type} [TopologicalSpace X]

private theorem notFinite [PolishSpace X] (h : ¬CountableDimensionalSpace X) :
    ¬FiniteDimensionalSpace X :=
  fun _ ↦ h finiteDimensional_secondCountable_regular_countableDimensional

private theorem noIsolated [T1Space X] [PreconnectedSpace X] (h : ¬CountableDimensionalSpace X) :
    ¬HasIsolatedPoint X := by
  intro hi
  have : Subsingleton X := connected_t1_hasIsolatedPoint_subsingleton
  exact h countableDimensional_of_subsingleton

private theorem punctiform [T2Space X] [BiconnectedSpace X] : PunctiformSpace X :=
  ⟨fun _ hc ↦ isTotallyDisconnected_of_isCompact_of_biconnectedSpace hc _ (Subset.rfl)⟩

private theorem notDisconnected [PreconnectedSpace X] (h : ¬CountableDimensionalSpace X) :
    ¬TotallyDisconnectedSpace X := by
  intro hd
  have : Subsingleton X := subsingleton_of_preconnected_totallyDisconnected
  exact h countableDimensional_of_subsingleton

public section

/-- TBE-OP-5367. A crowded infinite-dimensional example with a countable dispersion set. -/
theorem op5367 :
    PolishSpacesRowMUA3x012HasCountableDispersionSetAndNotHasIsolatedPointAndH32937D := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  exact ⟨X, t, inferInstance, notFinite h, hasDispersionPoint_hasCountableDispersionSet,
    noIsolated h, inferInstance⟩

/-- TBE-OP-5384. The collapse is biconnected and infinite-dimensional. -/
theorem op5384 : PolishSpacesRowMUA2x031BiconnectedAndNotFiniteDimensional := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  exact ⟨X, t, inferInstance, inferInstance, notFinite h, inferInstance⟩

/-- TBE-OP-5391. The biconnected collapse is not countable-dimensional. -/
theorem op5391 : PolishSpacesRowMUA2x038BiconnectedAndNotCountableDimensional := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  exact ⟨X, t, inferInstance, inferInstance, h, inferInstance⟩

/-- TBE-OP-5402. The crowded collapse is not countable-dimensional. -/
theorem op5402 :
    PolishSpacesRowMUA3x050HasCountableDispersionSetAndNotHasIsolatedPointAndH619B8F := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  exact ⟨X, t, inferInstance, h, hasDispersionPoint_hasCountableDispersionSet,
    noIsolated h, inferInstance⟩

/-- TBE-OP-5459. The punctiform square is connected but cannot be biconnected. -/
theorem op5459 : PolishSpacesRowMUA3x108ConnectedAndNotBiconnectedAndPunctiform := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦
    h countableDimensional_of_subsingleton
  have : PunctiformSpace X := punctiform
  refine ⟨X × X, inferInstance, ?_, inferInstance, inferInstance, prod_punctiform, inferInstance⟩
  intro hb
  exact (subsingleton_or_subsingleton_of_biconnected_prod (X := X) (Y := X)).elim
    (not_subsingleton X) (not_subsingleton X)

/-- TBE-OP-5471. The collapse has a dispersion point and infinite dimension. -/
theorem op5471 : PolishSpacesRowMUA2x120HasDispersionPointAndNotFiniteDimensional := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  exact ⟨X, t, inferInstance, notFinite h, hd, inferInstance⟩

/-- TBE-OP-5488. The collapse is totally path disconnected but not totally disconnected. -/
theorem op5488 :
    PolishSpacesRowMUA4x137TotallyPathDisconnectedAndNotTotallyDisconnectedAnHCD7A06 := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  exact ⟨X, t, inferInstance, notFinite h, hasDispersionPoint_hasCountableDispersionSet,
    inferInstance, notDisconnected h, BiconnectedSpace.totallyPathDisconnectedSpace⟩

/-- TBE-OP-5495. A punctiform example with a countable dispersion set but no countable dimension. -/
theorem op5495 :
    PolishSpacesRowMUA4x144NotTotallySeparatedAndPunctiformAndHasCountableDisHE69F99 := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  exact ⟨X, t, inferInstance, h, hasDispersionPoint_hasCountableDispersionSet, punctiform,
    inferInstance, fun _ ↦ notDisconnected h inferInstance⟩

/-- TBE-OP-5514. The punctiform square admits no countable dispersion set. -/
theorem op5514 : PolishSpacesRowMUA3x163ConnectedAndPunctiformAndNotHasCountableDispersionSet := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦
    h countableDimensional_of_subsingleton
  have : PunctiformSpace X := punctiform
  exact ⟨X × X, inferInstance, inferInstance, inferInstance,
    prod_not_hasCountableDispersionSet_of_baire_noIsolatedPoint_not_td
      (noIsolated h) (notDisconnected h), prod_punctiform, inferInstance⟩

end

end TopologyByExample.OpenProblems.Solutions.DispersionSweep
