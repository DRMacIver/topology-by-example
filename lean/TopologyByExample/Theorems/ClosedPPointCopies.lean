/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PPointClosedUnion
public import TopologyByExample.Theorems.OrdinalFamilyInterior
public import TopologyByExample.Theorems.ClosedClopenSeparation

/-!
# Closed copies of the remainder through a prescribed point

Under CH, every point of N* belongs to a closed copy of N* in which it is a
P-point. The copy is the remainder of the constructed omega-one family of
selected points, not the larger closure of all its clopen pieces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.StoneCechRemainder
open ClopenPatterns

/-- A non-P-point lies in a closed remainder copy where it becomes a P-point. -/
theorem exists_closed_pPoint_copy_of_not_pPoint (hCH : continuum.{0} = aleph 1)
    (p : StoneCechRemainder) (hpn : ¬SpecialPoints.IsPPoint p) :
    ∃ K : Set StoneCechRemainder, IsClosed K ∧ Nonempty (K ≃ₜ StoneCechRemainder) ∧
      ∃ hpK : p ∈ K, SpecialPoints.IsPPoint (⟨p, hpK⟩ : K) := by
  classical
  obtain ⟨A, hpA, hpnA⟩ := exists_clopen_sequence_of_not_pPoint hpn
  obtain ⟨C, hpC, hCov⟩ := exists_clopen_nhds_enumeration_of_ch hCH weightAtMost_continuum p
  let E := PPointClosedConstruction.pieces A C
    countableSeparation infiniteGdeltaInterior hpA hpnA hpC
  have hspec (a) := PPointClosedConstruction.pieces_spec A C
    countableSeparation infiniteGdeltaInterior hpA hpnA hpC a
  let f (a : OmegaOne) : StoneCechRemainder := (hspec a).1.choose
  have hf (a) : f a ∈ E a := (hspec a).1.choose_spec
  have hpair : Pairwise fun a b ↦ Disjoint (E a : Set StoneCechRemainder) (E b) :=
    PPointClosedConstruction.pieces_pairwise A C
      countableSeparation infiniteGdeltaInterior hpA hpnA hpC
  have htail (a b : OmegaOne) (hab : a ≤ b) : f b ∈ C a :=
    PPointClosedConstruction.pieces_subset_neighborhood A C
      countableSeparation infiniteGdeltaInterior hpA hpnA hpC hab (hf b)
  let K := closure (range f) \ range f
  let Y := closure (⋃ a, (E a : Set StoneCechRemainder))
  have hpcl : p ∈ closure (range f) := by
    apply mem_closure_iff.mpr
    intro O hO hpO
    obtain ⟨D, hD, hpD, hDO⟩ := exists_isClopen_mem_of_isOpen hO hpO
    obtain ⟨a, ha⟩ := hCov ⟨D, hD⟩ hpD
    have hfD : f a ∈ D := by
      have hm := htail a a le_rfl
      rw [ha] at hm
      exact hm
    exact ⟨f a, hDO hfD, mem_range_self a⟩
  have hpnf : p ∉ range f := by
    rintro ⟨a, ha⟩
    exact disjoint_left.mp (hspec a).2.1 (hf a) (ha.symm ▸ hpA)
  have hpK : p ∈ K := ⟨hpcl, hpnf⟩
  let pK : K := ⟨p, hpK⟩
  have hKY : K ⊆ Y := by
    apply (sdiff_subset : K ⊆ closure (range f)).trans
    apply closure_mono
    rintro _ ⟨a, rfl⟩
    exact mem_iUnion.mpr ⟨a, hf a⟩
  have hpY : p ∈ Y := hKY hpK
  have hpYP : SpecialPoints.IsPPoint (⟨p, hpY⟩ : Y) :=
    PPointClosedConstruction.isPPoint_in_closure A C
      countableSeparation infiniteGdeltaInterior hpA hpnA hpC hCov
  have hpKP : SpecialPoints.IsPPoint pK :=
    hpYP.of_isInducing (IsEmbedding.inclusion hKY).isInducing
  have hKclosed : IsClosed K := isClosed_separated_remainder f E hf hpair
  let : CompactSpace K := isCompact_iff_compactSpace.mp hKclosed.isCompact
  let : Nonempty K := ⟨pK⟩
  have hKS : CountableSeparation K := countableSeparation.closed hKclosed
  have hKG : InfiniteGdeltaInterior K :=
    infiniteGdeltaInterior_ordinal_remainder countableSeparation f E hf hpair C pK hCov htail hpKP
  have hKw : WeightAtMost K continuum :=
    weightAtMost_continuum.of_isInducing IsInducing.subtypeVal
  have hhomeo : Nonempty (K ≃ₜ StoneCechRemainder) :=
    nonempty_homeomorph_of_ch hCH hKS hKG countableSeparation infiniteGdeltaInterior
      hKw weightAtMost_continuum
  exact ⟨K, hKclosed, hhomeo, hpK, hpKP⟩

/-- Under CH every remainder point belongs to a closed copy of the remainder
in which it is a P-point. -/
theorem exists_closed_pPoint_copy (hCH : continuum.{0} = aleph 1) (p : StoneCechRemainder) :
    ∃ K : Set StoneCechRemainder, IsClosed K ∧ Nonempty (K ≃ₜ StoneCechRemainder) ∧
      ∃ hpK : p ∈ K, SpecialPoints.IsPPoint (⟨p, hpK⟩ : K) := by
  by_cases hp : SpecialPoints.IsPPoint p
  · exact ⟨univ, isClosed_univ, ⟨Homeomorph.Set.univ _⟩, mem_univ _,
      hp.of_isInducing IsInducing.subtypeVal⟩
  · exact exists_closed_pPoint_copy_of_not_pPoint hCH p hp

end TopologyByExample.StoneCechRemainder
