/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionCompression
public import TopologyByExample.Theorems.MonotoneContractionProfile

/-!
# Monotone normality and semilocal contractions

Every countably compact subspace is closed, is strictly Fréchet–Urysohn
and has property α₁. Those satisfying the countable chain condition are
compact and second countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [MonotonicallyNormalSpace X] [CountablyCompactSpace Y]

/-- Countably compact subspaces, even when initially presented only by a
continuous injection, are closed and have both selection properties. -/
theorem countablyCompactSubspace (hs : LocalHomotopy.SemiContractible X)
    {e : Y → X} (he : Continuous e) (hi : Function.Injective e) :
    IsClosedEmbedding e ∧ StrictlyFrechetUrysohn Y ∧ Alpha.Space .one Y := by
  have := stronglyKC hs
  exact ⟨closedEmbedding he hi, selection_of_countablyCompact he hi⟩

/-- Every continuous image of a countably compact ccc space in the ambient
space is compact and second countable. -/
theorem secondCountableImage (hs : LocalHomotopy.SemiContractible X)
    {f : Y → X} (hf : Continuous f) (hy : HasCountableChainCondition Y) :
    IsCompact (range f) ∧ SecondCountableTopology (range f) := by
  have hc := ccc_of_continuous_surjective hf.rangeFactorization rangeFactorization_surjective hy
  have hr : IsCountablyCompact (range f) := by
    rw [← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image hf
  have := isCountablyCompact_iff_countablyCompactSpace.mp hr
  have := monotoneNormal_of_embedding (IsEmbedding.subtypeVal (p := (· ∈ range f)))
  have := hereditarilyLindelof hc
  have := LocallyCCCSpace.of_global hc
  have hl : LocallySecondCountableSpace (range f) :=
    (localMetric_of_injection hs continuous_subtypeVal Subtype.val_injective).1
  refine ⟨isCompact_iff_compactSpace.mpr LindelofSpace.compactSpace, ?_⟩
  choose K hn hk using hl.out
  obtain ⟨s, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover (fun x ↦ interior (K x))
    (fun _ ↦ isOpen_interior) (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hn x)⟩)
  let U (x : s) := interior (K x.val)
  have : ∀ x : s, SecondCountableTopology (U x) :=
    fun _ ↦ (IsEmbedding.inclusion interior_subset).secondCountableTopology
  have := hs.to_subtype
  refine secondCountableTopology_of_countable_cover (U := U) (fun _ ↦ isOpen_interior)
    (eq_univ_of_forall fun x ↦ ?_)
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
  exact mem_iUnion.mpr ⟨⟨y, hy⟩, hxy⟩

end TopologyByExample.MonotoneContraction
