/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniformConeMetacompact
public import TopologyByExample.Theorems.UniformConeProduct
public import TopologyByExample.Theorems.UniformConeCategory
public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.Connectedness
public import Mathlib.Analysis.Real.Cardinality

/-!
# The uniform cone over the Tychonoff corkscrew

The cone is regular Hausdorff and arc connected. Its closed height-one copy
retains the corkscrew's functional separation and covering obstructions;
pseudocompactness and countable metacompactness pass to the whole cone.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Cardinal
namespace TopologyByExample.UniformConeCorkscrew

/-- The uniform-height cone over the canonical Tychonoff corkscrew. -/
abbrev Space := UniformCone TychonoffCorkscrew.Space

instance : Nontrivial Space :=
  ⟨⟨UniformCone.apex, UniformCone.base (Classical.arbitrary TychonoffCorkscrew.Space),
    (UniformCone.of_ne_apex _).symm⟩⟩

/-- Joining through the apex gives arcs between distinct points. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace Space
    := UniformCone.injectivelyPathConnectedSpace

/-- The closed height-one copy obstructs functional Hausdorffness. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace Space := by
  intro h
  let := h
  exact TychonoffCorkscrew.not_functionallyHausdorffSpace
    (FunctionallyHausdorffSpace.of_injective_continuous
      UniformCone.isEmbedding_base.injective UniformCone.continuous_base)

/-- The closed height-one copy obstructs countable paracompactness. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := by
  intro h
  let := h
  exact TychonoffCorkscrew.not_countablyParacompactSpace
    UniformCone.isClosedEmbedding_base.countablyParacompactSpace

/-- The closed height-one copy obstructs metacompactness. -/
theorem not_metacompactSpace : ¬MetacompactSpace Space := by
  intro h
  let := h
  exact TychonoffCorkscrew.not_metacompactSpace
    UniformCone.isClosedEmbedding_base.metacompactSpace

/-- The height-one copy obstructs first countability. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := by
  intro h
  let := h
  exact TychonoffCorkscrew.not_firstCountableTopology
    UniformCone.isEmbedding_base.isInducing.firstCountableTopology

/-- Countable metacompactness passes through compact slabs and their countable closed cover. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  let := TychonoffCorkscrew.countablyMetacompactSpace
  exact UniformCone.countablyMetacompactSpace

/-- The cylinder collapse transfers pseudocompactness. -/
theorem pseudocompactSpace : PseudocompactSpace Space := by
  let := TychonoffCorkscrew.pseudocompactSpace
  exact UniformCone.pseudocompactSpace

/-- The positive part maps openly onto the base, so it retains failure of CCC. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hp := ccc_of_isOpenEmbedding UniformCone.isOpenEmbedding_of h
  apply TychonoffCorkscrew.not_countableChainCondition
  exact ccc_of_continuous_surjective continuous_fst
    (fun x ↦ ⟨(x, ⟨1, zero_lt_one, le_rfl⟩), rfl⟩) hp

/-- Local connectedness of the cone would force the scattered corkscrew to be discrete. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Space := by
  intro h
  let := h
  let : LocallyConnectedSpace (TychonoffCorkscrew.Space × ConeHeight) :=
    UniformCone.isOpenEmbedding_of.locallyConnectedSpace
  let : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  let : LocallyConnectedSpace TychonoffCorkscrew.Space :=
    (isQuotientMap_fst (X := TychonoffCorkscrew.Space)
      (Y := ConeHeight)).isCoinducing.locallyConnectedSpace
  let := TychonoffCorkscrew.scatteredSpace
  let : DiscreteTopology TychonoffCorkscrew.Space := discreteTopology_of_locallyConnectedSpace
  exact TychonoffCorkscrew.not_firstCountableTopology inferInstance

/-- The continuum-sized spines raise the cardinality to continuum in every model. -/
theorem cardinality : #Space = continuum := by
  change #(Option (TychonoffCorkscrew.Space × ConeHeight)) = continuum
  rw [mk_option, mk_prod, TychonoffCorkscrew.cardinality,
    show #ConeHeight = continuum from mk_Ioc_real zero_lt_one]
  simp only [lift_uzero]
  rw [Cardinal.mul_eq_right aleph0_le_continuum aleph_one_le_continuum (aleph_pos 1).ne',
    Cardinal.add_eq_left aleph0_le_continuum (one_le_aleph0.trans aleph0_le_continuum)]

/-- Height is a nonconstant continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace Space :=
  UniformCone.not_stronglyConnectedSpace

/-- An isolated corkscrew point supplies an open Baire interval spine. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set Space) := by
  let := TychonoffCorkscrew.scatteredSpace
  have hp : HasIsolatedPoint TychonoffCorkscrew.Space := by
    by_contra hn
    let := isEmpty_of_scatteredSpace_of_not_hasIsolatedPoint hn
    exact isEmptyElim (Classical.arbitrary TychonoffCorkscrew.Space)
  let := hp
  exact UniformCone.not_isMeagre_univ

end TopologyByExample.UniformConeCorkscrew
