/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.SouslinProduct
public import TopologyByExample.Forcing.SouslinExtension.Borel
public import TopologyByExample.Forcing.SouslinPair.Diamond

/-!
# Removing `Q`-sets without changing the other properties

If two Souslin trees have a ccc product, forcing with one of them keeps the other. The extension
has no uncountable `Q`-set, still has a Souslin tree, and agrees with the ground model about the
remaining properties. Diamond gives such a pair of trees, coded by a single Souslin tree. So the
pair survives every forcing which preserves that tree and `ω₁`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- There are two Souslin trees whose product is ccc. -/
def SouslinPairIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ S T, ∃ (hS : S ∈ M) (hT : T ∈ M) (hSS : IsBinarySouslinTreeIn M S)
    (hTT : IsBinarySouslinTreeIn M T),
    HasCCC M (prodPoset (souslinTreePoset S hS hSS) (souslinTreePoset T hT hTT))

/-- Under diamond some Souslin tree codes a pair of Souslin trees with ccc product. The coding
works in every larger model with the same `ω₁` in which the tree is still Souslin. -/
theorem diamondIn_exists_souslinPair_code {M : Set ZFSet.{u}} [TransitiveModel M]
    (hD : DiamondIn M) :
    ∃ W ∈ M, IsBinarySouslinTreeIn M W ∧ ∀ (N : Set ZFSet.{u}) [TransitiveModel N], M ⊆ N →
      aleph1In N = aleph1In M → IsBinarySouslinTreeIn N W → SouslinPairIn N := by
  obtain ⟨W, hW, S, -, T, -, hWT, h⟩ := diamondIn_exists_souslin_pair hD
  exact ⟨W, hW, hWT, fun N _ hs h1 hN ↦ ⟨S, T, h N hs h1 hN⟩⟩

/-- The part of the profile calculation common to all Souslin tree extensions.
The existence of a further Souslin tree is a separate question. -/
structure BranchProperties (M N : Set ZFSet.{u}) [TransitiveModel M] [TransitiveModel N] :
    Prop where
  ch : CHIn N ↔ CHIn M
  power : PowerAleph1EqContinuumIn N ↔ PowerAleph1EqContinuumIn M
  splitting : SplittingNumberEqAleph1In N ↔ SplittingNumberEqAleph1In M
  tower : TowerNumberEqAleph1In M → TowerNumberEqAleph1In N
  bounding : BoundingNumberEqAleph1In N ↔ BoundingNumberEqAleph1In M
  dominating : DominatingNumberEqAleph1In N ↔ DominatingNumberEqAleph1In M
  covering : MeagreCoveringEqAleph1In N ↔ MeagreCoveringEqAleph1In M
  uniformity : MeagreUniformityEqAleph1In N ↔ MeagreUniformityEqAleph1In M
  noQSet : ¬ ExistsQSetIn N
  not_borel : ¬ BorelIn M → ¬ BorelIn N
  borel : ¬ BoundingNumberEqAleph1In M → BorelIn M → BorelIn N
  partition : ClosedPartitionIn M → ClosedPartitionIn N

/-- The branch extension in which another Souslin tree survives. -/
structure RemovesQSets (M N : Set ZFSet.{u}) [TransitiveModel M] [TransitiveModel N] : Prop
    extends BranchProperties M N where
  souslin : ExistsBinarySouslinTreeIn N

section Tree

variable (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
  (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
  (hG : IsGeneric (souslinTreePoset S hS hT) G)

/-- Forcing with any Souslin tree removes uncountable `Q`-sets and preserves
the cardinal characteristics. -/
theorem BranchProperties.of_generic :
    BranchProperties M.carrier (M.extend _ hG).carrier where
  ch := souslinTree_chIn_iff M hS hT hG
  power := souslinTree_powerAleph1EqContinuumIn_iff M hS hT hG
  splitting := souslinTree_splittingNumberEqAleph1In_iff M hS hT hG
  tower := souslinTree_towerNumberEqAleph1In M hS hT hG
  bounding := souslinTree_boundingNumberEqAleph1In_iff M hS hT hG
  dominating := souslinTree_dominatingNumberEqAleph1In_iff M hS hT hG
  covering := souslinTree_meagreCoveringEqAleph1In_iff M hS hT hG
  uniformity := souslinTree_meagreUniformityEqAleph1In_iff M hS hT hG
  noQSet := souslinTree_not_existsQSetIn M hS hT hG
  not_borel := fun h h' ↦ h (borelIn_of_souslinTree M hS hT hG h')
  borel := fun hb h ↦ souslinTree_borelIn M hS hT hG h hb
  partition := souslinTree_closedPartitionIn M hS hT hG

/-- Forcing with one of two Souslin trees whose product satisfies the countable chain condition
removes all uncountable `Q`-sets and keeps the other properties. -/
theorem RemovesQSets.of_pair {T : ZFSet.{u}} (hT' : T ∈ M.carrier)
    (hTT : IsBinarySouslinTreeIn M.carrier T)
    (hc : HasCCC M.carrier
      (prodPoset (souslinTreePoset S hS hT) (souslinTreePoset T hT' hTT))) :
    RemovesQSets M.carrier (M.extend _ hG).carrier where
  toBranchProperties := BranchProperties.of_generic M hS hT hG
  souslin := ⟨T, subset_genericExtension _ hG.one_mem hT',
    prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hT' hTT hc hG⟩

end Tree

/-- A model with two Souslin trees whose product is ccc has an extension with a Souslin tree
and no uncountable `Q`-set, with the other properties unchanged. -/
theorem SouslinPairIn.exists_extension (M : CTM.{u}) (h : SouslinPairIn M.carrier) :
    ∃ N : CTM.{u}, RemovesQSets M.carrier N.carrier := by
  obtain ⟨S, T, hS, hT, hSS, hTT, hc⟩ := h
  obtain ⟨G, hG, -⟩ := exists_generic M (souslinTreePoset S hS hSS) (ForcingPoset.one_mem_P _)
  exact ⟨M.extend _ hG, RemovesQSets.of_pair M hS hSS hG hT hTT hc⟩

end TopologyByExample.Forcing
