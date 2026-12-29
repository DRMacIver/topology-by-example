/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.Iteration
public import TopologyByExample.Forcing.FilterLaver.FillBook
public import TopologyByExample.Forcing.FilterLaver.SoleFormula
public import TopologyByExample.Forcing.FilterLaver.StepReflect
public import TopologyByExample.Forcing.Iteration.Iterand.Mix
public import TopologyByExample.Forcing.Model.Sections

/-!
# The iterand which fills families

A bookkeeping function gives names for families of sets of natural numbers. At each stage we use
Laver forcing with the coideal of the positive sets of the family, if it is sequential, and with the
coideal of all infinite sets otherwise. These iterands have the Laver property and preserve Souslin
trees, so they can alternate with other proper posets. If they are used at all stages with a name,
and the names are given at closed stages, then each sequential family of `ℵ₁` sets in the last model
has an infinite pseudo-intersection.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterLaver.Iteration

open TransitiveModel Mathias MillerReflect ProperIteration StageReflect TrivialAutomorphisms OCAZFC
open PartitionForcing PPointLimit CoidealTree ProperPreservation CreatureModel BoundedQSet

section Poset

variable (N : CTM.{u}) {J o v : ZFSet.{u}} (hJ : J ∈ N.carrier) (hJc : IsCoding J)
  (ho : o ∈ N.carrier) (hne : o.Nonempty) (hv : v ∈ N.carrier)

/-- The forcing satisfies the isomorphism condition. -/
theorem solePoset_isPicIn : IsPicIn N.carrier (solePoset N.carrier hJ hJc ho hne hv) :=
  codedPoset_isPicIn _ hJ hJc

/-- The forcing has the Laver property. -/
theorem hasLaverProperty_solePoset :
    HasLaverProperty (solePoset N.carrier hJ hJc ho hne hv) := fun G hG ↦ by
  obtain ⟨H, hH, he⟩ := exists_same _ hJ hJc hG
  have h := hasLaverProperty_poset _ H hH
  change Localizes _ _ (N.extend _ hH).carrier at h
  rw [he] at h
  exact h

/-- The forcing preserves Souslin trees. -/
theorem preservesSouslin_solePoset :
    PartitionForcing.Different.PreservesSouslin N (solePoset N.carrier hJ hJc ho hne hv) :=
  fun G hG W hW hWS ↦ by
    obtain ⟨H, hH, he⟩ := exists_same _ hJ hJc hG
    have h := poset_preserves_souslin N _ hW hWS hH
    rw [he] at h
    exact h

/-- A sequential family is filled in the extension. -/
theorem isFilledIn_solePoset (hs : IsSequentialIn N.carrier o v) {G : Set ZFSet.{u}}
    (hG : IsGeneric (solePoset N.carrier hJ hJc ho hne hv) G) :
    IsFilledIn (N.extend _ hG).carrier o v := by
  obtain ⟨H, hH, he⟩ := exists_same _ hJ hJc hG
  refine he ▸ isFilledIn_extend N hH (evens_mem omega_mem) evens_inf ho hv
    fun t ht _ a ha A hA ↦ ?_
  rw [sec_soleFam ho hne hv ht, soleFam_pos hs] at hA ⊢
  exact inter_positives hs ha hA (sectionOf_mem hv (trans ho ha)) fun n _ ↦ mem_sectionOf

end Poset

variable {M : CTM.{u}} {J o b : ZFSet.{u}} (ho : o ∈ M.carrier) (hne : o.Nonempty)
  (hJ : J ∈ M.carrier) (hJc : IsCoding J) (hb : b ∈ M.carrier)

/-- The iterand which fills the families given by `b`. -/
@[expose] noncomputable def soleSpec : CSIterSpec M (aleph2In M.carrier) :=
  (soleData M.carrier ho hne hJ hJc).spec hb

/-- The iterand satisfies the isomorphism condition. -/
theorem supplies_soleSpec_isPicIn :
    Supplies (soleSpec ho hne hJ hJc hb) fun N Q ↦ IsPicIn N.carrier Q :=
  Iterand.Described.supplies_spec _ _ fun N hN _ _ hc hg ↦
    solePoset_isPicIn N (hN hJ) hJc (hN ho) hne (famOf_mem (hN ho) hc hg)

/-- The iterand preserves Souslin trees. -/
theorem supplies_soleSpec_souslin :
    Supplies (soleSpec ho hne hJ hJc hb) PartitionForcing.Different.PreservesSouslin :=
  Iterand.Described.supplies_spec _ _ fun N hN _ _ hc hg ↦
    preservesSouslin_solePoset N (hN hJ) hJc (hN ho) hne (famOf_mem (hN ho) hc hg)

/-- The iterand can be used at the stages without a task. -/
theorem isLocalizing_soleSpec (F : SplittingPoset M) :
    F.IsLocalizing (soleSpec ho hne hJ hJc hb) where
  pic := supplies_soleSpec_isPicIn ho hne hJ hJc hb
  localizes β hβ P hP Q h₁ h₂ h₃ K hK H hH := by
    have h : Supplies (soleSpec ho hne hJ hJc hb) fun _ Q ↦ HasLaverProperty Q :=
      Iterand.Described.supplies_spec _ _ fun N hN _ _ hc hg ↦
        hasLaverProperty_solePoset N (hN hJ) hJc (hN ho) hne (famOf_mem (hN ho) hc hg)
    exact ((h β hβ P hP Q h₁ h₂ h₃ K hK H hH).of_subset
      (subset_genericExtension P hK.one_mem)).localizesIn _ _
  small _ _ hcc hs := by
    have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
    exact (soleData M.carrier ho hne hJ hJc).names_small hcc hs (fun t ht ↦ small_trans
      (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small) ht)
      (hasInjectionIn_trans (finSeqs_mem_of_mem hω) hω aleph1In_mem isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))

/-- The iterand at a stage at which an iteration uses it. -/
theorem soleSpec_eval {S : CSIterSpec M (aleph2In M.carrier)} {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) (h : SameStage S (soleSpec ho hne hJ hJc hb) β)
    {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K) :
    ∃ hv : famOf o (entry b β) (genericSet (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K) ∈
        (M.extend _ hK).carrier,
      (csIterStageQ M S hβ).eval hK =
        solePoset (M.extend _ hK).carrier (subset_genericExtension _ hK.one_mem hJ) hJc
          (subset_genericExtension _ hK.one_mem ho) hne hv := by
  refine ⟨famOf_mem (subset_genericExtension _ hK.one_mem ho) (subset_genericExtension _ hK.one_mem
    (entry_mem hb (trans aleph2In_mem hβ))) (genericSet_mem_genericExtension _ hK.toIsFilter), ?_⟩
  exact ((soleData M.carrier ho hne hJ hJc).eval_eq hb (trans aleph2In_mem hβ) _ rfl _
    ((csIterStageQ_QP _ hβ).trans (congrFun₂ h.qp _ _))
    ((csIterStageQ_Qle _ hβ).trans (congrFun₂ h.qle _ _))
    ((csIterStageQ_Qone _ hβ).trans (congrFun₂ h.qone _ _)) hK).trans rfl

/-- **Filling.** If the iterand is used at all stages at which a name is given, and names are given
at closed stages, then each sequential family of `ℵ₁` sets in the last model has an infinite
pseudo-intersection. -/
theorem sequentialFamiliesFilledIn_sole {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S)
    (hCH : CHIn M.carrier) (hne : (aleph1In M.carrier).Nonempty)
    (hbs : GuessesAtClosedStages M.carrier b)
    (hS : ∀ α ∈ aleph2In M.carrier, CountablyBounded M.carrier α →
      SameStage S (soleSpec aleph1In_mem hne hJ hJc hb) α)
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (StageReflect.full S) G) :
    SequentialFamiliesFilledIn (M.extend _ hG).carrier := by
  refine filled_of_guesses hAll hCH hbs hPs hG fun α hα hcb K hK hs H hH ↦ ?_
  obtain ⟨hv, he⟩ := soleSpec_eval aleph1In_mem hne hJ hJc hb hα (hS α hα hcb) hK
  revert hH
  rw [he]
  exact fun hH ↦ isFilledIn_solePoset _ _ hJc _ hne hv hs hH

end TopologyByExample.Forcing.FilterLaver.Iteration
