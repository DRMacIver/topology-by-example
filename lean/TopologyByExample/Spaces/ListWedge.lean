/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.ListDispersion
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Spaces.KnasterDeletedPlankBouquet
public import TopologyByExample.Spaces.SolomonScattered
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.MediumCluster8MainClosures
public import Mathlib.Analysis.Real.Cardinality

/-!
# Wedges of the list space with Knaster–Kuratowski bouquets

Attach a bouquet at the dispersion point of the countable list space. The list space is
a retract of the wedge, so its fixed-point-free map gives one on the wedge. The bouquet
is also a retract, and its indexing space embeds as a closed subspace. Varying the index
space gives examples containing `βℕ`, failing countable metacompactness, or having
cardinality greater than `2 ^ 𝔠`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample.ListWedge

/-- Attaching any pointed space at the empty list preserves failure of the fixed-point
property. A fixed point would project to a fixed point of deletion. -/
theorem not_fixedPointProperty {Y : Type*} [TopologicalSpace Y] (a : Y) :
    ¬FixedPointProperty (WedgeAt ListDispersion.Space Y ListDispersion.p a) := by
  intro h
  let f : WedgeAt ListDispersion.Space Y ListDispersion.p a → _ :=
    WedgeAt.inl (x₀ := ListDispersion.p) (y₀ := a) ∘ ListDispersion.shift ∘ WedgeAt.retractLeft
  have hf : Continuous f := WedgeAt.continuous_inl.comp
    (ListDispersion.continuous_shift.comp WedgeAt.continuous_retractLeft)
  obtain ⟨x, hx⟩ := h.out f hf
  apply ListDispersion.shift_ne (WedgeAt.retractLeft x)
  simpa [f] using congrArg WedgeAt.retractLeft hx

/-- The wedge with the bouquet indexed by `D`. -/
abbrev Space (D : Type) :=
  WedgeAt ListDispersion.Space (KnasterDowkerBouquet D) ListDispersion.p KnasterDowkerBouquet.apex

variable {D : Type} [TopologicalSpace D]

instance [T2Space D] : T1Space (Space D) :=
  (WedgeAt.t1Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩

instance [T2Space D] [TotallyDisconnectedSpace D] : HasDispersionPoint (Space D) :=
  WedgeAt.hasDispersionPoint_of_dispersion isClosed_singleton isClosed_singleton
    ListDispersion.isTotallyDisconnected_compl_p
    KnasterDowkerBouquet.isTotallyDisconnected_compl_apex

/-- The base points of the bouquet remain a closed copy of the indexing space. -/
theorem isClosedEmbedding_base :
    IsClosedEmbedding (WedgeAt.inr ∘ KnasterDowkerBouquet.base : D → Space D) :=
  (WedgeAt.isClosedEmbedding_inr isClosed_singleton).comp
    KnasterDowkerBouquet.isClosedEmbedding_base

/-- The bouquet over the ultrafilters contains a copy of `βℕ` even before attaching
the countable list space. -/
abbrev BetaBouquet := KnasterDowkerBouquet (Ultrafilter ℕ)

instance : ContainsBetaNat BetaBouquet :=
  ⟨KnasterDowkerBouquet.base, KnasterDowkerBouquet.isClosedEmbedding_base.isEmbedding⟩

/-- Compactness of the indexing space implies paracompactness of this bouquet. -/
theorem BetaBouquet.paracompactSpace : ParacompactSpace BetaBouquet :=
  CompactParacompactProfiles.knasterDowkerBouquet_paracompactSpace_of_compactSpace

/-- The bouquet over the ultrafilters is fully normal. -/
theorem BetaBouquet.fullyT4Space : FullyT4Space BetaBouquet := by
  have := BetaBouquet.paracompactSpace
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

/-- The wedge containing the ultrafilters. -/
abbrev Beta := Space (Ultrafilter ℕ)

instance : ContainsBetaNat Beta :=
  ⟨_, isClosedEmbedding_base.isEmbedding⟩

/-- The wedge with the bouquet indexed by Solomon's scattered space. -/
abbrev Solomon := Space SolomonScattered

/-- Countable metacompactness would pass to the closed copy of Solomon's space. -/
theorem Solomon.not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Solomon :=
  fun _ ↦ SolomonScattered.not_countablyMetacompactSpace
    (isClosedEmbedding_base (D := SolomonScattered)).countablyMetacompactSpace

/-- The discrete double power set of the reals. -/
def Index := Set (Set ℝ)

instance : TopologicalSpace Index := ⊥

instance : DiscreteTopology Index := ⟨rfl⟩

/-- Cantor's theorem applied to the power set of the real line. -/
theorem Index.large : 2 ^ 𝔠 < #Index := by
  change 2 ^ 𝔠 < #(Set (Set ℝ))
  rw [mk_set, mk_set, mk_real]
  exact Cardinal.cantor _

instance : Uncountable Index := by
  rw [← aleph0_lt_mk_iff]
  exact (aleph0_le_continuum.trans (Cardinal.cantor _).le).trans_lt Index.large

/-- A wedge with more than `2 ^ 𝔠` base points. -/
abbrev Large := Space Index

/-- The closed copy of the indexing space gives a lower cardinality bound. -/
theorem Large.not_cardinalityAtMostTwoToContinuum : ¬#Large ≤ 2 ^ 𝔠 :=
  fun h ↦ Index.large.not_ge
    ((mk_le_of_injective (isClosedEmbedding_base (D := Index)).injective).trans h)

/-- A closed discrete uncountable subspace precludes Lindelöfness. -/
theorem Large.not_lindelofSpace : ¬LindelofSpace Large := by
  intro h
  have : LindelofSpace Index := (isClosedEmbedding_base (D := Index)).LindelofSpace
  exact not_countable (countable_of_Lindelof_of_discrete (X := Index))

/-- The wedge with the bouquet indexed by the deleted Tychonoff plank. -/
abbrev Plank := Space DeletedTychonoffPlank

/-- The deleted plank is totally separated, so the glued point is a dispersion point. -/
theorem Plank.hasDispersionPoint : HasDispersionPoint Plank := by
  have := DeletedTychonoffPlank.totallySeparatedSpace
  infer_instance

/-- The continuous retraction onto the bouquet preserves its obstruction to the
countable chain condition. -/
theorem Plank.not_ccc :
    ¬∀ S : Set (Set Plank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  not_countableChainCondition_of_surjective WedgeAt.continuous_retractRight
    (fun y ↦ ⟨WedgeAt.inr y, WedgeAt.retractRight_inr y⟩)
    MediumCluster8MainClosures.KnasterDeletedPlankBouquet.not_ccc

/-- An unbounded real-valued function on the bouquet pulls back along the retraction. -/
theorem Plank.not_pseudocompactSpace : ¬PseudocompactSpace Plank := by
  intro h
  apply MediumCluster8MainClosures.KnasterDeletedPlankBouquet.not_pseudocompactSpace
  constructor
  intro g
  let f : C(Plank, ℝ) := ⟨g ∘ WedgeAt.retractRight, g.continuous.comp
    WedgeAt.continuous_retractRight⟩
  have he : range f = range g := by
    refine Subset.antisymm (by rintro _ ⟨x, rfl⟩; exact ⟨_, rfl⟩) ?_
    rintro _ ⟨y, rfl⟩
    exact ⟨WedgeAt.inr y, congrArg g (WedgeAt.retractRight_inr y)⟩
  rw [← he]
  exact h.bddAbove_and_bddBelow_range f

/-- Attaching a countable space to a bouquet of cardinality continuum preserves
that cardinality. -/
theorem Plank.cardinal_eq_continuum : #Plank = 𝔠 := by
  have hc := MediumCluster8MainClosures.KnasterDeletedPlankBouquet.cardinal_eq_continuum
  have hs : Function.Surjective (Sum.elim WedgeAt.inl WedgeAt.inr :
      ListDispersion.Space ⊕ KnasterDeletedPlankBouquet → Plank) := by
    intro z
    have hz : z ∈ range WedgeAt.inl ∪ range WedgeAt.inr :=
      WedgeAt.range_inl_union_range_inr.symm ▸ mem_univ z
    rcases hz with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr y, rfl⟩
  apply le_antisymm
  · refine (mk_le_of_surjective hs).trans ?_
    rw [mk_sum, lift_id, lift_id, hc,
      Cardinal.add_eq_right aleph0_le_continuum (mk_le_aleph0.trans aleph0_le_continuum)]
  · rw [← hc]
    exact mk_le_of_injective (f := (WedgeAt.inr : KnasterDeletedPlankBouquet → Plank))
      WedgeAt.inr_injective

/-- The wedge over the beta compactification of the naturals fails the fixed-point property. -/
theorem Beta.not_fixedPointProperty : ¬FixedPointProperty Beta :=
  ListWedge.not_fixedPointProperty _

/-- The wedge over Solomon’s space fails the fixed-point property. -/
theorem Solomon.not_fixedPointProperty : ¬FixedPointProperty Solomon :=
  ListWedge.not_fixedPointProperty _

/-- The wedge over the discrete double power set of the reals fails the fixed-point property. -/
theorem Large.not_fixedPointProperty : ¬FixedPointProperty Large :=
  ListWedge.not_fixedPointProperty _

/-- The wedge over the deleted plank fails the fixed-point property. -/
theorem Plank.not_fixedPointProperty : ¬FixedPointProperty Plank :=
  ListWedge.not_fixedPointProperty _

end TopologyByExample.ListWedge
