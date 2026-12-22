/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Code
public import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
public import TopologyByExample.Forcing.PartitionForcing.Different.Nice
public import TopologyByExample.Forcing.ProperModels.Reals
import TopologyByExample.Forcing.PartitionForcing.Different.Real
import TopologyByExample.Forcing.PartitionForcing.SouslinIterate
import TopologyByExample.Forcing.Proper.Laver

/-!
# The forcing with wide trees as an iterand

The forcing with wide trees is given by bounded formulas, so it can be iterated with countable
support. We collect its properties in the form which is used for iterations with several kinds of
iterands: it satisfies the isomorphism condition, its extensions are bounding, it makes the reals
of the preceding model meagre, and it preserves Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.Different

open TransitiveModel ProperIteration

/-- All generic extensions by the poset are bounding. -/
def GivesBounding (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), Bounding N.carrier (N.extend Q hH).carrier

/-- The poset preserves all Souslin trees. -/
def PreservesSouslin (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∀ T ∈ N.carrier, IsBinarySouslinTreeIn N.carrier T →
    IsBinarySouslinTreeIn (N.extend Q hH).carrier T

/-- Finitely decisive posets give bounding extensions. -/
theorem givesBounding_of_finitelyDecisive {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : FinitelyDecisive N.carrier Q) : GivesBounding N Q :=
  fun _ hH ↦ hQ.reflecting.bounding hH

/-- Finitely decisive posets preserve Souslin trees. -/
theorem preservesSouslin_of_finitelyDecisive {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : FinitelyDecisive N.carrier Q) : PreservesSouslin N Q :=
  fun _ hH _ hT hTS ↦ hQ.souslin N hT hTS hH

/-- The set of nodes is countable in every model. -/
theorem isCountableIn_full (M : CTM.{u}) : IsCountableIn M.carrier full.{u} :=
  isCountableIn_of_subset full_mem (finSeqs_mem_of_mem omega_mem) (fun _ h ↦ full_sub h)
    isCountableIn_finSeqs_omega

/-- A code of the nodes by natural numbers in the model. -/
def nodeCode (M : CTM.{u}) : ZFSet.{u} := Classical.choose (isCountableIn_full M)

/-- The code of the nodes belongs to the model. -/
theorem nodeCode_mem (M : CTM.{u}) : nodeCode M ∈ M.carrier :=
  (Classical.choose_spec (isCountableIn_full M)).1

/-- The code of the nodes is injective. -/
theorem isInjection_nodeCode (M : CTM.{u}) : IsInjection full ZFSet.omega (nodeCode M) :=
  (Classical.choose_spec (isCountableIn_full M)).2

section Copy

variable {M N : CTM.{u}} (hN : M.carrier ⊆ N.carrier)

/-- The poset of codes gives bounding extensions. -/
theorem givesBounding_code : GivesBounding N ((wideBounded M (nodeCode_mem M)).poset hN) := by
  intro G hG
  obtain ⟨e, he⟩ := exists_copy (isInjection_nodeCode M) (nodeCode_mem M) hN
  obtain ⟨H, hH, h⟩ := he.exists_extend hG
  rw [← h]
  exact (widePoset_reflecting _).bounding hH

/-- The poset of codes preserves Souslin trees. -/
theorem preservesSouslin_code :
    PreservesSouslin N ((wideBounded M (nodeCode_mem M)).poset hN) := by
  intro G hG T hT hTS
  obtain ⟨e, he⟩ := exists_copy (isInjection_nodeCode M) (nodeCode_mem M) hN
  obtain ⟨H, hH, h⟩ := he.exists_extend hG
  have hs := souslin_of_bounded N hH hT hTS
    (proper_preserves_aleph1 N _ (widePoset_isProper _) hH)
    fun _ _ hE hp ↦ widePoset_exists_bounded N hT hTS hE hp
  revert hs
  rw [h]
  exact id

/-- The poset of codes makes the reals of the ground model meagre. -/
theorem makesMeagre_code : MakesMeagre N ((wideBounded M (nodeCode_mem M)).poset hN) := by
  intro G hG
  obtain ⟨e, he⟩ := exists_copy (isInjection_nodeCode M) (nodeCode_mem M) hN
  obtain ⟨H, hH, h⟩ := he.exists_extend hG
  rw [← h]
  exact widePoset_makesMeagre N H hH

end Copy

section Spec

variable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- **The forcing with wide trees as an iterand.** The conditions have nice names, so that the
conditions of an iteration are small. -/
def wideSpec : CSIterSpec M κ := niceSpec (wideBounded M (nodeCode_mem M)) hκ ho

/-- The iterands with wide trees satisfy the isomorphism condition. -/
theorem supplies_wide_isPicIn : Supplies (wideSpec M hκ ho) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_niceSpec _ hκ ho fun _ hN ↦ isPicIn_code (isInjection_nodeCode M) _ hN

/-- The extensions by the iterands with wide trees are bounding. -/
theorem supplies_wide_givesBounding : Supplies (wideSpec M hκ ho) GivesBounding :=
  supplies_niceSpec _ hκ ho fun _ hN ↦ givesBounding_code hN

/-- The iterands with wide trees preserve Souslin trees. -/
theorem supplies_wide_preservesSouslin : Supplies (wideSpec M hκ ho) PreservesSouslin :=
  supplies_niceSpec _ hκ ho fun _ hN ↦ preservesSouslin_code hN

/-- The iterands with wide trees make the reals of the preceding extension meagre. -/
theorem supplies_wide_makesMeagre : Supplies (wideSpec M hκ ho) MakesMeagre :=
  supplies_niceSpec _ hκ ho fun _ hN ↦ makesMeagre_code hN

end Spec

end TopologyByExample.Forcing.PartitionForcing.Different
