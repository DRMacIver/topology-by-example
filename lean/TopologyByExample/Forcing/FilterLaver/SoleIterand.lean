/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.Iteration
public import TopologyByExample.Forcing.SilverModels.FreeStages
public import TopologyByExample.Forcing.FilterLaver.StepFilled
public import TopologyByExample.Forcing.FilterLaver.SoleFormula
import all TopologyByExample.Forcing.FilterLaver.Filled
import TopologyByExample.Forcing.PartitionForcing.Different.Avoid
import TopologyByExample.Forcing.ProperModels.LimitStages

/-!
# The iterand which fills families

A bookkeeping function gives names for families of sets of natural numbers. At each stage we use
Laver forcing with the coideal of the positive sets of the family, if it is sequential, and with the
coideal of all infinite sets otherwise. These iterands have the Laver property and preserve Souslin
trees, so they can alternate with other proper posets. If they are used at all stages with a name,
and the names are given at closed stages, then each sequential family of `ℵ₁` sets in the last model
has an infinite pseudo-intersection.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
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
  exact inter_positives hs ha hA (sec_mem hv (trans ho ha)) fun n _ ↦ mem_sec

end Poset

variable {M : CTM.{u}} {J o b : ZFSet.{u}} (ho : o ∈ M.carrier) (hne : o.Nonempty)
  (hJ : J ∈ M.carrier) (hJc : IsCoding J) (hb : b ∈ M.carrier)

/-- The iterand which fills the families given by `b`. -/
@[expose] noncomputable def soleSpec : CSIterSpec M (aleph2In M.carrier) :=
  (soleData M.carrier ho hne hJ hJc).spec hb

/-- The iterand satisfies the isomorphism condition. -/
theorem supplies_soleSpec_isPicIn :
    Supplies (soleSpec ho hne hJ hJc hb) fun N Q ↦ IsPicIn N.carrier Q :=
  Described.supplies_spec _ _ fun N hN _ _ hc hg ↦
    solePoset_isPicIn N (hN hJ) hJc (hN ho) hne (famOf_mem (hN ho) hc hg)

/-- The iterand preserves Souslin trees. -/
theorem supplies_soleSpec_souslin :
    Supplies (soleSpec ho hne hJ hJc hb) PartitionForcing.Different.PreservesSouslin :=
  Described.supplies_spec _ _ fun N hN _ _ hc hg ↦
    preservesSouslin_solePoset N (hN hJ) hJc (hN ho) hne (famOf_mem (hN ho) hc hg)

/-- The iterand can be used at the stages without a task. -/
theorem isLocalizing_soleSpec (F : SplittingPoset M) :
    F.IsLocalizing (soleSpec ho hne hJ hJc hb) where
  pic := supplies_soleSpec_isPicIn ho hne hJ hJc hb
  localizes β hβ P hP Q h₁ h₂ h₃ K hK H hH := by
    have h : Supplies (soleSpec ho hne hJ hJc hb) fun _ Q ↦ HasLaverProperty Q :=
      Described.supplies_spec _ _ fun N hN _ _ hc hg ↦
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
    (hbs : ∀ F ∈ PartitionForcing.Small M.carrier, ∀ P, ClosureTest M.carrier P →
      ∃ α ∈ aleph2In M.carrier, CountablyBounded M.carrier α ∧ ClosedFor P α ∧ entry b α = F)
    (hS : ∀ α ∈ aleph2In M.carrier, CountablyBounded M.carrier α →
      SameStage S (soleSpec aleph1In_mem hne hJ hJc hb) α)
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (StageReflect.full S) G) :
    SequentialFamiliesFilledIn (M.extend _ hG).carrier := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hN1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  have hsub : ZFSet.omega.{u} ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  have hw := omega_mem (M := M.carrier)
  have hZ := prod_mem h1 hw
  have hZ1 : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) ZFSet.omega)
      (aleph1In M.carrier) :=
    hasInjectionIn_trans hZ (prod_mem h1 h1) h1 (hasInjectionIn_prod_map h1 hw h1 h1
      (hasInjectionIn_of_subset h1 fun _ h ↦ h) (hasInjectionIn_of_subset hw hsub))
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)
  have hZs : ZFSet.prod (aleph1In M.carrier) ZFSet.omega ⊆ PartitionForcing.Small M.carrier :=
    fun z hz ↦ by
      have ho {i : ZFSet.{u}} (hi : i ∈ aleph1In M.carrier) :
          i ∈ PartitionForcing.Small M.carrier := ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)
      obtain ⟨i, hi, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
      exact small_pair (ho hi) (ho (hsub ht))
  intro v hv hs
  rw [hN1] at hs ⊢
  obtain ⟨F, hF, α₀, hα₀, hFv⟩ := Different.exists_smallName_of_small (hAll.aleph2CC hCH) hPs hG
    hZ hZs hZ1 hv
  obtain ⟨T, hP, hPs'⟩ := exists_closureTest_sequential hG hAll hCH (ground_subset hG h1) hv hs
  have hα₀M := trans h2 hα₀
  have hQ : ClosureTest M.carrier (fun x y ↦ ∀ i ∈ x, ∃ j ∈ y, α₀ ∈ j) :=
    .of_bound (R := fun _ j ↦ α₀ ∈ j) (by zfdef) fun _ _ ↦
      ⟨_, isLimitOrdinal_aleph2In.2.2 α₀ hα₀, ZFSet.mem_insert _ _⟩
  obtain ⟨α, hα, hcb, hcl, hbα⟩ := hbs F hF _ (hP.and hQ)
  have hαo := isOrdinal_aleph2In.mem hα
  have hαα : α₀ ⊆ α := by
    obtain ⟨γ, hγ⟩ := countablyBounded_nonempty hcb
    obtain ⟨δ, -, hγδ, -, h⟩ := hcl γ hγ
    obtain ⟨j, hj, hβj⟩ := h γ hγδ
    exact hαo.isTransitive _ (hαo.isTransitive _ hj hβj)
  have hsα := hPs' α hα hcb (hcl.mono fun _ _ h ↦ h.1)
  have hK := PartitionForcing.generic_upTo hG hα
  -- the family given at the stage
  have hvw (a) (ha : a ∈ aleph1In M.carrier) (n) (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair a n ∈ v ↔
      ZFSet.pair a n ∈ famOf (aleph1In M.carrier) (entry b α)
        (genericSet (csIterPoset M S (ZFSet.mem_insert_of_mem _ hα))
          (PartitionForcing.upTo (S := S) α G)) := by
    have hz := ZFSet.pair_mem_prod.mpr ⟨ha, hn⟩
    rw [hFv α hα hαα _ hz, famOf, ZFSet.mem_sep, and_iff_right hz, hbα]
    exact exists_congr fun p ↦ and_congr_left fun _ ↦ (mem_genericSet hK.subset).symm
  have hsα' := FilterLaver.isSequentialIn_congr hvw hsα
  obtain ⟨H, hH, hle⟩ := PartitionForcing.exists_step hG hα
  obtain ⟨hv', he⟩ := soleSpec_eval h1 hne hJ hJc hb hα (hS α hα hcb) hK
  revert hH
  rw [he]
  intro hH hle
  obtain ⟨X, hX, hXi, hXa⟩ := isFilledIn_solePoset _ _ hJc _ hne hv' hsα' hH
  refine ⟨X, hle hX, hXi, fun a ha ↦ ?_⟩
  obtain ⟨k, hk, h⟩ := hXa a ha
  exact ⟨k, hk, fun n hn hkn hnX ↦ (hvw a ha n hn).mpr (h n hn hkn hnX)⟩

end TopologyByExample.Forcing.FilterLaver.Iteration
