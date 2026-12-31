/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSmallDispersion
public import TopologyByExample.Theorems.LindelofPartition
public import TopologyByExample.Theorems.LocalCountabilityMaps
import TopologyByExample.Theorems.LocalCountabilityImplications
import TopologyByExample.Theorems.LocalToGlobal
import TopologyByExample.Theorems.EmbeddingHeredity

/-!
# Covering dimension on clopen partitions

A refinement of a finite cover on each piece gives one on the
whole space with the same multiplicity bound. This localises the
normal dispersion theorem to clopen σ-compact pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DispersionNetwork

variable {X : Type*} [TopologicalSpace X]


/-- Glue finite open shrinkings on disjoint open pieces. -/
theorem dimension_partition {P : Set (Set X)} (hp : ⋃₀ P = univ)
    (hd : P.PairwiseDisjoint id) (ho : ∀ U ∈ P, IsOpen U) {n : ℕ}
    (h : ∀ U ∈ P, CoveringDimLe U n) : CoveringDimLe X n := by
  intro m A ha hc
  have he (U : P) := h U.val U.property m
    (fun i ↦ Subtype.val ⁻¹' A i) (fun i ↦ (ha i).preimage continuous_subtypeVal)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  choose V hv hs heq hm using he
  let B (i : Fin m) := ⋃ U : P, Subtype.val '' V U i
  refine ⟨B, fun i ↦ isOpen_iUnion fun U ↦
    (ho _ U.property).isOpenMap_subtypeVal _ (hv U i), ?_, ?_, ?_⟩
  · exact fun i ↦ iUnion_subset fun U ↦ image_subset_iff.mpr (hs U i)
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hp.ge (mem_univ x))
    obtain ⟨i, hi⟩ := mem_iUnion.mp ((heq ⟨U, hu⟩).ge (mem_univ (⟨x, hx⟩ : U)))
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨⟨U, hu⟩, ⟨x, hx⟩, hi, rfl⟩⟩
  intro x
  obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hp.ge (mem_univ x))
  refine (ncard_le_ncard ?_ (toFinite _)).trans (hm ⟨U, hu⟩ ⟨x, hx⟩)
  intro i hi
  obtain ⟨W, y, hy, hy'⟩ := mem_iUnion.mp hi
  have hw : x ∈ W.val := hy' ▸ y.property
  have ee : W = ⟨U, hu⟩ :=
    Subtype.ext (by_contra fun hn ↦ disjoint_left.mp (hd W.property hu hn) hw hx)
  subst W
  exact (show y = ⟨x, hx⟩ from Subtype.ext hy') ▸ hy

/-- Countable dispersion bounds dimension in the locally σ-compact case. -/
theorem local_dimension [NormalSpace X] [HasCountableDispersionSet X]
    [LocallySigmaCompactSpace X] [ParaLindelofSpace X] : DimAtMostOneSpace X := by
  have : LocallyLindelofSpace X := LocallySigmaCompactSpace.lindelof
  obtain ⟨P, hp, hd, hc⟩ := LocallyLindelofSpace.clopen_partition (X := X)
  refine ⟨dimension_partition hp hd (fun U hu ↦ (hc U hu).1.isOpen) ?_⟩
  intro U hu
  have he := (hc U hu).1.isClosed.isClosedEmbedding_subtypeVal
  have : LocallySigmaCompactSpace U := LocallySigmaCompactSpace.of_closedEmbedding he
  have : LindelofSpace U := isLindelof_iff_lindelofSpace.mp (hc U hu).2
  have : SigmaCompactSpace U := LocallySigmaCompactSpace.sigmaCompact
  have : NormalSpace U := he.normalSpace
  have : HasCountableDispersionSet U :=
    hasCountableDispersionSet_of_injective he.injective he.continuous
  exact (dimension (X := U)).out

end TopologyByExample.DispersionNetwork
