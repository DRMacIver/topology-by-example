/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.KnasterDeletedCorkscrewBouquet
public import TopologyByExample.Spaces.KnasterDeletedPlankBouquet
public import TopologyByExample.Spaces.KnasterNonUrysohnBouquet
public import TopologyByExample.Spaces.KnasterNyikosBouquet
public import TopologyByExample.Spaces.KnasterOmegaOneBouquet
public import TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
public import TopologyByExample.Spaces.KnasterRudinBouquet
public import TopologyByExample.Spaces.KnasterTychonoffCorkscrewBouquet
public import TopologyByExample.Spaces.KnasterTychonoffPlankBouquet
public import TopologyByExample.Theorems.BouquetClassical
import all TopologyByExample.Theorems.BridgeClassicalProfiles
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers

/-!
# Size and tightness for bouquets over particular index spaces

The closed embedding of the base transports the obstruction to countable
tightness from the closed ordinal interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.BouquetClassical

open KnasterDowkerBouquet BridgeProfiles OrdinalCombinatorics

local instance : Nonempty NonUrysohn := ⟨NonUrysohn.pole false⟩

private theorem size {D : Type} [Nonempty D] (h : #D ≤ 𝔠) :
    #(KnasterDowkerBouquet D) = 𝔠 := card.trans (max_eq_right h)

theorem omega_card : #KnasterOmegaOneBouquet = 𝔠 := size omega_le

theorem closed_card : #KnasterOmegaOnePlusOneBouquet = 𝔠 := size closed_le

theorem plank_card : #KnasterTychonoffPlankBouquet = 𝔠 := size plank_le

theorem sum_card : #KnasterOmegaOneTychonoffBouquet = 𝔠 :=
  size (sum_le omega_le plank_le)

theorem deleted_card : #KnasterDeletedPlankBouquet = 𝔠 := size deleted_le

theorem cork_card : #KnasterTychonoffCorkscrewBouquet = 𝔠 := size cork_le

theorem deleted_cork_card : #KnasterDeletedCorkscrewBouquet = 𝔠 := size deleted_cork_le

theorem non_card : #KnasterNonUrysohnBouquet = 𝔠 := size small

theorem balogh_card : #Balogh.Bouquet = 𝔠 := size balogh_le

theorem nyikos_card (h : Diamond) : #(KnasterNyikosBouquet h) = 𝔠 :=
  size (NyikosDowker.cardinal_space_continuum h).le

theorem rudin_card : #KnasterRudinBouquet = #RudinDowker.Space :=
  card.trans (max_eq_left RudinDowker.continuum_le_cardinal)

theorem closed_not_tight : ¬ CountablyTightSpace KnasterOmegaOnePlusOneBouquet :=
  not_tight isClosedEmbedding_base.isEmbedding

theorem plank_not_tight : ¬ CountablyTightSpace KnasterTychonoffPlankBouquet :=
  not_tight (isClosedEmbedding_base.isEmbedding.comp plank)

theorem sum_not_tight : ¬ CountablyTightSpace KnasterOmegaOneTychonoffBouquet :=
  not_tight (isClosedEmbedding_base.isEmbedding.comp (IsEmbedding.inr.comp plank))

theorem deleted_not_tight : ¬ CountablyTightSpace KnasterDeletedPlankBouquet :=
  not_tight (isClosedEmbedding_base.isEmbedding.comp deleted)

theorem cork_not_tight : ¬ CountablyTightSpace KnasterTychonoffCorkscrewBouquet :=
  not_tight (isClosedEmbedding_base.isEmbedding.comp
    ((TychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted))

theorem deleted_cork_not_tight : ¬ CountablyTightSpace KnasterDeletedCorkscrewBouquet :=
  not_tight (isClosedEmbedding_base.isEmbedding.comp
    ((DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted))

theorem balogh_large : 𝔠 ≤ #Balogh.Space := by
  let f : Set ℕ → Balogh.Space := fun s ↦ ⟨s,0⟩
  rw [← mk_set_nat]
  exact mk_le_of_injective (f := f) fun _ _ h ↦ congrArg (fun x : Balogh.Space ↦ x.index) h

theorem omega_un : Uncountable OmegaOne :=
  aleph0_lt_mk_iff.mp (by rw [OrdinalCardinalities.omegaOne]; exact aleph0_lt_aleph_one)

theorem closed_un : Uncountable (OnePoint OmegaOne) := by
  have := omega_un
  exact OnePoint.coe_injective.uncountable

theorem plank_un : Uncountable (OnePoint OmegaOne × OnePoint ℕ) := by
  have := closed_un
  exact plank.injective.uncountable

theorem sum_un : Uncountable OmegaOneSumTychonoffPlank := by
  have := omega_un
  exact Function.Injective.uncountable Sum.inl_injective

theorem deleted_un : Uncountable DeletedTychonoffPlank := by
  have := closed_un
  exact deleted.injective.uncountable

theorem cork_un : Uncountable TychonoffCorkscrew.Space := by
  have := deleted_un
  exact (TychonoffCorkscrew.closedEmbedding_chart 0).injective.uncountable

theorem deleted_cork_un : Uncountable DeletedTychonoffCorkscrew.Space := by
  have := deleted_un
  exact (DeletedTychonoffCorkscrew.closedEmbedding_chart 0).injective.uncountable

theorem balogh_un : Uncountable Balogh.Space :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le balogh_large)

theorem rudin_un : Uncountable RudinDowker.Space :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le RudinDowker.continuum_le_cardinal)

theorem nyikos_un (h : Diamond) : Uncountable (NyikosDowker.Space h) :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le
    (NyikosDowker.cardinal_space_continuum h).ge)


theorem non_baire : BaireSpace KnasterNonUrysohnBouquet := baire

theorem non_sequence : HasNontrivialConvergentSequence KnasterNonUrysohnBouquet := sequence

theorem rudin_not_tight : ¬ CountablyTightSpace KnasterRudinBouquet := by
  intro h
  have hc := CompactHausdorff.countablyTightSpace_of_embedding
    (KnasterDowkerBouquet.isClosedEmbedding_base (D := RudinDowker.Space)).isEmbedding
  have : DiscreteTopology RudinDowker.Space := PSpace.discrete_of_countablyTight
  exact RudinDowker.not_countablyParacompactSpace inferInstance

theorem non_dim : CountableDimensionalSpace KnasterNonUrysohnBouquet := by
  have : CountableDimensionalSpace NonUrysohn := countableDimensionalSpace_of_countable
  exact dim

theorem jones_dim {Y : Type*} [TopologicalSpace Y] [ZeroDimensionalSpace Y]
    (d : DoubleJones.Data Y) : CountableDimensionalSpace (DoubleJones.Space d) := by
  let G : Bool ⊕ ℤ → Set (DoubleJones.Space d)
    | .inl false => {.neg}
    | .inl true => {.pos}
    | .inr n => range (d.chart n)
  have hz : ∀ i, ZeroDimensionalSpace (G i) := by
    rintro ((_ | _)|n)
    · exact inferInstanceAs (ZeroDimensionalSpace ({.neg} : Set (DoubleJones.Space d)))
    · exact inferInstanceAs (ZeroDimensionalSpace ({.pos} : Set (DoubleJones.Space d)))
    exact (Homeomorph.zeroDimensionalSpace_iff
      (d.closedEmbedding_chart n).isEmbedding.toHomeomorph).mp inferInstance
  obtain ⟨e,he⟩ := exists_surjective_nat (Bool ⊕ ℤ)
  refine ⟨G ∘ e,eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_,fun n ↦ hz _⟩
  obtain ⟨z,rfl⟩ := d.surjective_quotient x
  obtain ⟨i,hi⟩ : ∃ i, d.quotient z ∈ G i := by
    cases z with
    | neg => exact ⟨.inl false,rfl⟩
    | pos => exact ⟨.inl true,rfl⟩
    | layer n y => exact ⟨.inr n,y,rfl⟩
  obtain ⟨n,rfl⟩ := he i
  exact ⟨n,hi⟩

theorem cork_dim : CountableDimensionalSpace TychonoffCorkscrew.Space :=
  jones_dim TychonoffCorkscrew.gluing

theorem deleted_cork_dim : CountableDimensionalSpace DeletedTychonoffCorkscrew.Space := by
  have := cork_dim
  exact PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

theorem cork_bouquet_dim : CountableDimensionalSpace KnasterTychonoffCorkscrewBouquet := by
  have := cork_dim
  exact dim

theorem deleted_cork_bouquet_dim :
    CountableDimensionalSpace KnasterDeletedCorkscrewBouquet := by
  have := deleted_cork_dim
  exact dim

open TopologicalSpace in
theorem second {D : Type} [TopologicalSpace D] [FirstCountableTopology D] [Countable D] :
    SecondCountableTopology (KnasterDowkerBouquet D) := by
  have : FirstCountableTopology (KnasterDowkerBouquet D) := first
  choose V hv hb using fun x : KnasterDowkerBouquet D ↦
    (nhds_basis_opens x).exists_antitone_subbasis
  let s := insert apex (range (base (D := D)))
  let B := (⋃ x ∈ s, range (V x)) ∪
    (⋃ d : D, (fun U ↦ petal d '' U) '' countableBasis KInner)
  have hc : B.Countable := (((countable_range _).insert _).biUnion fun _ _ ↦
    countable_range _).union (countable_iUnion fun _ ↦ (countable_countableBasis _).image _)
  suffices h : IsTopologicalBasis B from h.secondCountableTopology hc
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro U (h|h)
    · obtain ⟨x,_,n,rfl⟩ := mem_iUnion₂.mp h
      exact (hv x n).2
    obtain ⟨d,V,hV,rfl⟩ := mem_iUnion.mp h
    exact (isOpenEmbedding_petal d).isOpenMap _ (isOpen_of_mem_countableBasis hV)
  intro x U hx hu
  by_cases hs : x ∈ s
  · obtain ⟨n,_,hn⟩ := (hb x).toHasBasis.mem_iff.mp (hu.mem_nhds hx)
    exact ⟨V x n,.inl (mem_iUnion₂.mpr ⟨x,hs,mem_range_self _⟩),(hv x n).1,hn⟩
  cases x with
  | apex => exact (hs (mem_insert _ _)).elim
  | base d => exact (hs (mem_insert_of_mem _ (mem_range_self _))).elim
  | petal d z =>
    obtain ⟨W,hw,hz,he⟩ := (isBasis_countableBasis KInner).isOpen_iff.mp
      (hu.preimage (continuous_petal d)) z hx
    exact ⟨_,.inr (mem_iUnion.mpr ⟨d,W,hw,rfl⟩),mem_image_of_mem _ hz,image_subset_iff.mpr he⟩

private theorem obstruct {D : Type} [TopologicalSpace D] {f : OnePoint OmegaOne → D}
    (he : IsEmbedding f) : ¬ RadialSpace (KnasterDowkerBouquet D) :=
  fun _ ↦ not_tight he tight_of_radial

theorem closed_not_radial : ¬ RadialSpace KnasterOmegaOnePlusOneBouquet :=
  obstruct IsEmbedding.id

theorem plank_not_radial : ¬ RadialSpace KnasterTychonoffPlankBouquet :=
  obstruct plank

theorem sum_not_radial : ¬ RadialSpace KnasterOmegaOneTychonoffBouquet :=
  obstruct (IsEmbedding.inr.comp plank)

theorem deleted_not_radial : ¬ RadialSpace KnasterDeletedPlankBouquet :=
  obstruct deleted

theorem cork_not_radial : ¬ RadialSpace KnasterTychonoffCorkscrewBouquet :=
  obstruct ((TychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted)

theorem deleted_cork_not_radial : ¬ RadialSpace KnasterDeletedCorkscrewBouquet :=
  obstruct ((DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted)

theorem rudin_not_radial : ¬ RadialSpace KnasterRudinBouquet := by
  intro h
  have : CountablyTightSpace RudinDowker.Space := tight_of_radial
  have : DiscreteTopology RudinDowker.Space := PSpace.discrete_of_countablyTight
  exact RudinDowker.not_countablyParacompactSpace inferInstance

end TopologyByExample.BouquetClassical
