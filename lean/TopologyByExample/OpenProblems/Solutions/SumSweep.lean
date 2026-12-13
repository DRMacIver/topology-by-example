/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesOrderDim

/-!
# Distinguishing points in disjoint sums of Polish spaces

Three sums distinguish points by isolation, local compactness or the existence of a clopen
neighbourhood basis. In the last case, both summands are totally separated and nowhere locally
compact. Only one admits a clopen basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SumSweep

open PolishSpaces FrontierMined

/-- A homogeneous sum with a nonempty zero-dimensional summand is zero-dimensional
on the other summand as well. Transport clopen neighbourhoods by homeomorphisms. -/
theorem zeroDimensional_of_homogeneous_sum {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [Nonempty Y] [ZeroDimensionalSpace Y] [HomogeneousSpace (X ⊕ Y)] :
    ZeroDimensionalSpace X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ↦ IsClopen.isOpen) ?_
  intro x U hx hU
  obtain ⟨h, he⟩ := HomogeneousSpace.out (Sum.inl x : X ⊕ Y) (Sum.inr y)
  have hy : y ∈ Sum.inr ⁻¹' (h '' (Sum.inl '' U)) := ⟨_, mem_image_of_mem _ hx, he⟩
  obtain ⟨V, hV, hyV, hsub⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hy
    ((h.isOpenMap _ (isOpenMap_inl _ hU)).preimage continuous_inr)
  refine ⟨Sum.inl ⁻¹' (h ⁻¹' (Sum.inr '' V)),
    ((isClopen_image_inr hV).preimage h.continuous).preimage continuous_inl,
    ⟨y, hyV, he.symm⟩, ?_⟩
  rintro z ⟨w, hw, hwz⟩
  obtain ⟨_, ⟨a, ha, rfl⟩, heq⟩ := hsub hw
  exact Sum.inl_injective (h.injective (heq.trans hwz)) ▸ ha

private theorem seed_sum_not_homogeneous :
    ¬HomogeneousSpace (ClopenTransversalSeed.Space ⊕ Unit) := by
  have : HasIsolatedPoint Unit := ⟨(), isOpen_discrete _⟩
  exact sum_not_homogeneous_of_not_discrete_hasIsolatedPoint fun _ ↦
    ClopenTransversalSeed.not_totallySeparatedSpace inferInstance

/-- TBE-OP-5430. Adjoin an isolated point to the clopen transversal seed. -/
theorem op5430 :
    PolishSpacesRowMUA3x078TotallyDisconnectedAndNotTotallySeparatedAndNotHomHE4BAD9 :=
  ⟨ClopenTransversalSeed.Space ⊕ Unit, inferInstance, inferInstance, seed_sum_not_homogeneous,
    inferInstance, inferInstance, fun h ↦
      ClopenTransversalSeed.not_totallySeparatedSpace (totallySeparatedSpace_sum_iff.mp h).1⟩

/-- TBE-OP-5440. The same sum fails bihomogeneity. -/
theorem op5440 :
    PolishSpacesRowMUA3x088TotallyDisconnectedAndNotTotallySeparatedAndNotBihH2AB7AF := by
  obtain ⟨X, t, hc, hn, hs, hd, ht⟩ := op5430
  exact ⟨X, t, fun _ ↦ hn bihomogeneous_homogeneous, hc, hs, hd, ht⟩

private theorem erdos_baire_nowhere :
    NowhereLocallyCompactSpace (CompleteErdos ⊕ (ℕ → ℕ)) :=
  sum_nowhereLocallyCompact_iff.mpr ⟨completeErdos_nowhereLocallyCompact,
    piNat_nowhereLocallyCompact (fun _ ↦
      Infinite.not_finite (finite_of_compact_of_discrete (X := ℕ)))⟩

private theorem erdos_baire_not_homogeneous :
    ¬HomogeneousSpace (CompleteErdos ⊕ (ℕ → ℕ)) := fun _ ↦
  CompleteErdos.not_zeroDimensionalSpace (zeroDimensional_of_homogeneous_sum (Y := ℕ → ℕ))

/-- TBE-OP-5487. Complete Erdős space and Baire space differ in zero-dimensionality. -/
theorem op5487 :
    PolishSpacesRowMUA3x136TotallyDisconnectedAndNowhereLocallyCompactAndNotHH6D7F01 :=
  ⟨CompleteErdos ⊕ (ℕ → ℕ), inferInstance, inferInstance, erdos_baire_not_homogeneous,
    erdos_baire_nowhere, inferInstance, inferInstance⟩

/-- TBE-OP-5501. The same sum is totally separated. -/
theorem op5501 :
    PolishSpacesRowMUA3x150TotallySeparatedAndNowhereLocallyCompactAndNotBihoH31F8DB :=
  ⟨CompleteErdos ⊕ (ℕ → ℕ), inferInstance, fun _ ↦
    erdos_baire_not_homogeneous bihomogeneous_homogeneous, inferInstance,
    erdos_baire_nowhere, inferInstance, inferInstance⟩

private theorem cantor_erdos_no_isolated : ¬HasIsolatedPoint ((ℕ → Bool) ⊕ CompleteErdos) :=
  fun h ↦ (sum_hasIsolatedPoint_iff.mp h).elim piNat_not_hasIsolatedPoint
    completeErdos_not_hasIsolatedPoint

/-- TBE-OP-5489. The Cantor summand is compact open and the other has positive dimension. -/
theorem op5489 :
    PolishSpacesRowMUA4x138TotallyDisconnectedAndNotZeroDimensionalAndNotNowhHEB808C := by
  refine ⟨(ℕ → Bool) ⊕ CompleteErdos, inferInstance, inferInstance, cantor_erdos_no_isolated,
    ?_, inferInstance, inferInstance, fun h ↦
      CompleteErdos.not_zeroDimensionalSpace (zeroDimensionalSpace_sum_iff.mp h).2⟩
  intro h
  have := (sum_nowhereLocallyCompact_iff.mp h).1
  exact (locallyCompact_nowhereLocallyCompact_isEmpty (X := ℕ → Bool)).false (fun _ ↦ false)

/-- TBE-OP-5496. The summands differ in local compactness and an order would embed complete
Erdős space in the real line. -/
theorem op5496 :
    PolishSpacesRowMUA4x145TotallySeparatedAndNotHasIsolatedPointAndNotHomogeH471DCD := by
  have := completeErdos_nowhereLocallyCompact
  refine ⟨(ℕ → Bool) ⊕ CompleteErdos, inferInstance, inferInstance, cantor_erdos_no_isolated,
    sum_not_homogeneous_of_locallyCompact_nowhereLocallyCompact, ?_, inferInstance,
    inferInstance⟩
  intro h
  exact completeErdos_not_embeddableInRealLine (sum_embeddableInRealLine_iff.mp
    (secondCountable_linearlyOrderable_embeddableInRealLine h)).2

end TopologyByExample.OpenProblems.Solutions.SumSweep
