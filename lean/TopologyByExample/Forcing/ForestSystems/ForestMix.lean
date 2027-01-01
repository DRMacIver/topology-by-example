/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.ForestTightness
public import TopologyByExample.Forcing.LadderRows.TwoIterands
public import TopologyByExample.Forcing.LadderRows.Stationary
public import TopologyByExample.Forcing.ProperPreservation.Stages
public import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Mixing the forest and the ladder system with bounding posets

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R p q h E F a b x y : ZFSet.{u}} {j : ℕ}

open ProperIteration ProperPreservation RowHitting UniverseProfile LadderPoset
  PartitionForcing.Different Approximation

variable {M : CTM.{u}} {S L : ZFSet.{u}} {A B F : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}}

/-- At intermediate stages with the same first uncountable ordinal the specified
iterand is the forest forcing. -/
@[expose] def SuppliesForest (F : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  Supplies F (fun N Q ↦ IsPicIn N.carrier Q ∧
    (aleph1In N.carrier = aleph1In M.carrier → Q = forestPoset N.carrier))

/-- The forest alternates with the ladder at odd stages. -/
noncomputable abbrev forestMix (D : System M.carrier E L)
    (A B F : CSIterSpec M (aleph2In M.carrier)) :=
  alternate (limitMix A B) (limitSuccMix (D.spec A.κ_mem A.κ_ord) F)

variable (D : System M.carrier E L) (hf : SuppliesForest F)

include hf

theorem forestMix_chStages (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hTM : T ∈ M.carrier) (hTs : IsStationaryIn M.carrier T) (hT : ∀ δ ∈ T, δ ∉ E) :
    CHStages (forestMix D A B F) :=
  (picAt_alternate (supplies_limitMix (picStep_of_isPicIn hA T) (picStep_of_isPicIn hB T))
    (supplies_limitSuccMix (D.supplies_picStep _ _ hT)
      (picStep_of_isPicIn (hf.mono fun _ _ h ↦ h.1) T)) hTM hTs).chStages hCH

variable (ha : CHStages (forestMix D A B F))
  (hg : IsGeneric (csIterPoset M (forestMix D A B F) (ZFSet.mem_insert _ _)) G)

include ha hg

theorem forestMix_noTree : ¬ ExistsBinarySouslinTreeIn (M.extend _ hg).carrier := by
  refine ha.not_existsBinarySouslinTreeIn hg ?_
  intro α hα
  obtain ⟨β, hβ, hαβ, h⟩ := hf.cofinally_not_limitSucc
    (A := D.spec A.κ_mem A.κ_ord) (C := limitMix A B) α hα
  refine ⟨β, hβ, hαβ, fun hβ _ hK ↦ ?_⟩
  have he := (h hβ _ hK).2 (iter_aleph1 ha.proper (ZFSet.mem_insert_of_mem _ hβ) hK)
  rw [he]
  exact destroysSouslinTrees_forest _ forest_isProperIn

theorem forestMix_bounding (hA : Supplies A GivesBounding) (hB : Supplies B GivesBounding) :
    Bounding M.carrier (M.extend _ hg).carrier := by
  refine bounding_iteration ha.proper (fun γ hγ K hK ↦ ?_) _ (ZFSet.mem_insert _ _) G hg
  refine PartitionPromise.alternate_stage
    (Φ := fun N Q ↦ aleph1In N.carrier = aleph1In M.carrier → GivesBounding N Q)
    ((supplies_limitMix hA hB).mono fun _ _ h _ ↦ h)
    (supplies_limitSuccMix ((D.supplies_totallyProper _ _).mono fun _ _ h _ ↦
      PartitionPromise.givesBounding_of_totallyProper h)
      (hf.mono fun N Q h h1 ↦ ?_)) hγ hK (iter_aleph1 ha.proper (ZFSet.mem_insert_of_mem _ hγ) hK)
  rw [h.2 h1]
  exact forest_givesBounding _

/-- The submodel selected for ladder uniformisation can be taken from a stationary
set disjoint from the indices of the ladders. -/
theorem forestMix_tightAt (h : IsGroundNodes M.carrier S) (hs : IsSplittingNodes M.carrier S)
    (hA : Supplies A KeepsTight) (hB : Supplies B KeepsTight)
    (hTM : T ∈ M.carrier) (hTs : IsStationaryIn M.carrier T) (hT : ∀ δ ∈ T, δ ∉ E) :
    TightAt M S (M.extend _ hg) := by
  refine h.isTight_iteration_of_step ha.proper (fun γ hγ K hK ↦ ?_) _ (ZFSet.mem_insert _ _) G hg
  have h1 := iter_aleph1 ha.proper (ZFSet.mem_insert_of_mem _ hγ) hK
  refine PartitionPromise.alternate_stage
    (Φ := fun N Q ↦ IsStationaryIn N.carrier T → KeepsNodes M S N Q)
    ((supplies_limitMix hA hB).mono fun _ _ ht _ ↦ keepsNodes_of_tight hs ht)
    (supplies_limitSuccMix ((D.supplies_keepsTight _ _ hT).mono fun N Q hu hT hMN he ↦
      keepsNodes_of_tight hs (hu he hT) hMN he)
      (hf.mono fun N Q hu _ hMN he ↦ ?_)) hγ hK
    (hTs.extend hTM (ha.isProper_stage (ZFSet.mem_insert_of_mem _ hγ)) hK)
    (subset_genericExtension _ hK.one_mem) h1
  rw [hu.2 he]
  exact forest_keepsNodes hs N hMN he

assert_standard_axioms forestMix_noTree
assert_standard_axioms forestMix_bounding
assert_standard_axioms forestMix_tightAt

end TopologyByExample.Forcing.CompactLSpaces
