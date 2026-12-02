/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CollapseClopens
public import TopologyByExample.Theorems.LocalParovicenko
public import TopologyByExample.Theorems.ParovicenkoCH

/-!
# Collapsing a nowhere dense P-set preserves the CH remainder

The open complement supplies infinite G-delta interiors, including in sets
meeting the collapsed point. Pullback of clopens bounds the quotient weight.
Together with countable clopen separation these are the exact hypotheses
needed for the existing CH reconstruction theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal OnePoint
namespace TopologyByExample

namespace ClopenPatterns

/-- All clopens form a base, so their cardinality bounds the weight. -/
theorem WeightAtMost.of_cardinal_clopens {X : Type} [TopologicalSpace X]
    [ZeroDimensionalSpace X] {κ : Cardinal} (hc : #(Clopens X) ≤ κ) : WeightAtMost X κ := by
  have he : (range fun C : Clopens X ↦ (C : Set X)) = {S : Set X | IsClopen S} := by
    ext S
    exact ⟨fun ⟨C, he⟩ ↦ he ▸ C.isClopen, fun h ↦ ⟨⟨S, h⟩, rfl⟩⟩
  refine ⟨range (fun C : Clopens X ↦ (C : Set X)), ?_, mk_range_le.trans hc⟩
  rw [he]
  exact isTopologicalBasis_isClopen

/-- A continuous surjection onto a zero-dimensional space bounds its weight by source clopens. -/
theorem WeightAtMost.of_continuous_surjective {X Y : Type}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [ZeroDimensionalSpace Y]
    {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hw : WeightAtMost X κ)
    {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f) : WeightAtMost Y κ := by
  let g : Clopens Y → Clopens X := fun U ↦ ⟨f ⁻¹' (U : Set Y), U.isClopen.preimage hf⟩
  have hg : Function.Injective g := by
    intro U V he
    apply Clopens.ext
    exact hs.preimage_injective (congrArg (fun C : Clopens X ↦ (C : Set X)) he)
  exact WeightAtMost.of_cardinal_clopens
    ((mk_le_of_injective hg).trans (cardinal_clopens_le hκ hw))

end ClopenPatterns
namespace ClosedSetCollapse
open ClopenPatterns

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- A nowhere dense exceptional set does not destroy infinite G-delta interiors. -/
theorem infiniteGdeltaInterior {F : Set X} (hF : IsClosed F) (hn : F.Nonempty)
    (hi : interior F = ∅) (hG : InfiniteGdeltaInterior X) :
    InfiniteGdeltaInterior (Space F) := by
  intro S hS hSn
  have hpre : (collapse F ⁻¹' S).Nonempty := by
    obtain ⟨y, hy⟩ := hSn
    obtain ⟨x, rfl⟩ := surjective hn y
    exact ⟨x, hy⟩
  have hinf := hG _ (hS.preimage (continuous hF)) hpre
  have hout : ∃ x ∈ interior (collapse F ⁻¹' S), x ∉ F := by
    by_contra! h
    have he : interior (collapse F ⁻¹' S) ⊆ interior F := by
      simpa only [interior_interior] using interior_mono h
    rw [hi] at he
    exact hinf.nonempty.ne_empty (subset_empty_iff.mp he)
  obtain ⟨x, hx, hxF⟩ := hout
  have hcomp : InfiniteGdeltaInterior ↥(Fᶜ) :=
    InfiniteGdeltaInterior.of_isOpenEmbedding hF.isOpen_compl.isOpenEmbedding_subtypeVal hG
  apply InfiniteGdeltaInterior.interior_of_openEmbedding OnePoint.isOpenEmbedding_coe hcomp hS
  refine ⟨⟨x, hxF⟩, ?_⟩
  have hxs := interior_subset hx
  simpa only [mem_preimage, collapse, dite_eq_right hxF] using hxs

/-- Under CH the quotient of the remainder by a nonempty nowhere dense closed P-set
is again homeomorphic to the remainder, and the collapsed point is a P-point. -/
theorem exists_homeomorph_remainder (hCH : continuum.{0} = aleph 1)
    {F : Set StoneCechRemainder} (hF : IsClosed F) (hn : F.Nonempty)
    (hp : SpecialPoints.IsPSet F) (hi : interior F = ∅) :
    Nonempty (Space F ≃ₜ StoneCechRemainder) ∧ SpecialPoints.IsPPoint (∞ : Space F) := by
  let := locallyCompact_compl hF
  refine ⟨?_, isPPoint_infty hF hn hp⟩
  apply nonempty_homeomorph_of_ch hCH
    (countableSeparation hF hn hp StoneCechRemainder.countableSeparation)
    (infiniteGdeltaInterior hF hn hi StoneCechRemainder.infiniteGdeltaInterior)
    StoneCechRemainder.countableSeparation StoneCechRemainder.infiniteGdeltaInterior
    _ StoneCechRemainder.weightAtMost_continuum
  exact WeightAtMost.of_continuous_surjective aleph0_le_continuum
    StoneCechRemainder.weightAtMost_continuum (continuous hF) (surjective hn)

end ClosedSetCollapse
end TopologyByExample
