/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Iterations
public import TopologyByExample.Forcing.JointProfiles.SouslinFree
public import TopologyByExample.Forcing.OstaszewskiFull.Steps
public import TopologyByExample.Forcing.OstaszewskiFull.Meets
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.OstaszewskiFull.CohenRow
import TopologyByExample.Forcing.HitSystems.Iterate
import TopologyByExample.Forcing.OstaszewskiFull.Narrow
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionTight.SacksRows
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.ProperPreservation.NarrowTests
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.OstaszewskiFull.MoreRows
import TopologyByExample.Forcing.OstaszewskiFull.SilverRows
import TopologyByExample.Forcing.OstaszewskiFull.WideRows
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Further models with a countably compact dense system

An iteration of iterands which keep full systems of neighbourhoods and which preserve Souslin trees,
over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, gives a model with a Souslin tree and with a
countably compact dense system of neighbourhoods on `ω₁`. We apply this to Cohen forcing, to the
forcing with narrow sets and to the forcing with wide trees. Sacks forcing meets dense sets of
countable elementary submodels, so it keeps full systems, and the same follows for the model of
Sacks forcing without Souslin trees. We state this together with the profiles of these models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation UniverseProfile SubOstaszewski
open PartitionForcing PartitionForcing.Different PartitionPromise RowHitting

/-- Posets which meet countably many traces on countable elementary submodels meet dense sets. -/
theorem SubOstaszewski.meetsDense_of_meetsTraces {V : Set ZFSet.{u}} [TransitiveModel V]
    {Q : ForcingPoset V} (hQ : MeetsTraces V Q) : MeetsDense V Q := by
  intro θ N hN hP hL D hD hDN hd p hpN hp
  have hω := omega_mem (M := V)
  have hPV := Q.P_mem
  let c (n : ZFSet.{u}) := ZFSet.sep (fun a ↦ ZFSet.pair n a ∈ D) Q.P
  let F := ZFSet.pairSep (fun n X ↦ ∀ a ∈ Q.P, a ∈ X ↔ ZFSet.pair n a ∈ D) ZFSet.omega
    (powersetIn V Q.P)
  have hF : F ∈ V := pairSep_mem (by zfdef) hω (powersetIn_mem hPV)
  have hFi {n X : ZFSet.{u}} : ZFSet.pair n X ∈ F ↔ n ∈ ZFSet.omega ∧ X = c n := by
    refine pair_mem_pairSep.trans (and_congr_right fun _ ↦ ⟨fun ⟨hX, h⟩ ↦ ?_, ?_⟩)
    · refine ZFSet.ext fun a ↦ ⟨fun ha ↦ ?_, fun ha ↦ ?_⟩
      · have := ((mem_powersetIn hPV).mp hX).2 ha
        exact ZFSet.mem_sep.mpr ⟨this, (h a this).1 ha⟩
      · exact (h a (ZFSet.mem_sep.mp ha).1).2 (ZFSet.mem_sep.mp ha).2
    · rintro rfl
      have hcV : c n ∈ V := sep_mem_of_definable (by
        have := TransitiveModel.trans hω ‹n ∈ ZFSet.omega›
        zfdef) hPV
      exact ⟨(mem_powersetIn hPV).mpr ⟨hcV, ZFSet.sep_subset⟩, fun a ha ↦
        ZFSet.mem_sep.trans (and_iff_right ha)⟩
  have hfun : ZFSet.IsFunc ZFSet.omega (ran F) F := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ⟨c n, hFi.mpr ⟨hn, rfl⟩, fun X hX ↦ (hFi.mp hX).2⟩⟩
    obtain ⟨n, hn, X, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩
  have hA : ran F ∈ V := ran_mem hF
  have hAc : IsCountableIn V (ran F) := (isCountableIn_iff_empty_or_surj hA).mpr
    (.inr ⟨F, hF, hfun, fun X hX ↦ by
      obtain ⟨n, hn⟩ := mem_ran.mp hX
      exact ⟨n, (hFi.mp hn).1, hn⟩⟩)
  obtain ⟨S, hS, h⟩ := hQ hN.mem hN.regular hN.omega hN.elem hP hL hA hAc (fun E hE W hW hWP ↦ by
    obtain ⟨n, hn⟩ := mem_ran.mp hE
    obtain ⟨hnω, rfl⟩ := hFi.mp hn
    obtain ⟨a, ha, haW⟩ := hd n hnω W hW hWP
    exact ⟨a, (hDN n a ha).1, ZFSet.mem_sep.mpr ⟨haW.mem_left, ha⟩, haW⟩) hpN hp
  refine ⟨S, hS, fun n r hr ↦ ?_⟩
  obtain ⟨a, ha, har⟩ := h _ (mem_ran.mpr ⟨_, hFi.mpr ⟨zfNat_mem_omega n, rfl⟩⟩) r hr
  exact ⟨a, (ZFSet.mem_sep.mp ha).2, har⟩

/-- A property of all iterands holds at arbitrarily late stages. -/
theorem ProperIteration.Supplies.cofinally {M : CTM.{u}} {A : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies A Φ) : Cofinally A Φ :=
  fun α hα ↦ ⟨α, hα, subset_rfl, fun hα K hK ↦ h.stage α hα K hK⟩

/-- The iterands of the Sacks iteration keep full systems. -/
theorem SubOstaszewski.supplies_sacks_keepsFull {M : CTM.{u}} :
    Supplies (sacksIterSpec M) KeepsFull :=
  supplies_sacks.mono fun N _ h ↦ h ▸ keepsFull_of_meetsDense
    (meetsDense_of_meetsTraces PartitionTight.meetsTraces_sacks)
    (isPicIn_sacks (V := N.carrier)).proper

/-- **The Sacks model without Souslin trees and with a countably compact dense system.** The model
has the profile of the Sacks model, with a partition of the Cantor space into `ℵ₁` closed sets, no
Souslin trees and no uncountable `Q`-sets, and it has a countably compact dense system of
neighbourhoods on `ω₁`, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_sacks_noTree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_sacks_noTree.{u} power
  have hA : Supplies (sacksIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_sacks.mono fun _ _ h ↦ h ▸ isPicIn_sacks
  have hS := (souslinFree_spec hM.ch (hM.large rfl) hA
    (supplies_sacks.mono fun _ _ h ↦ h ▸ addsReal_sacks _) hG).2.2.1
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsFullSystemIn hS
    (existsFullSystemIn_souslinFree hM.diamond hA supplies_sacks_keepsFull
      hG)).existsCompactDenseSystemIn⟩

/-- Iterands which keep full systems and preserve Souslin trees give models with a Souslin tree and
a countably compact dense system, with either value of `2^ℵ₁ > 𝔠`. -/
theorem exists_tree_compactDenseSystem {s b d c n B P : Bool}
    (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q) (hAr : ∀ M, Supplies (A M) AddsReal)
    (hAs : ∀ M, Supplies (A M) PreservesSouslin) (hAk : ∀ M, Supplies (A M) KeepsFull)
    (h : ∀ M : CTM.{u}, CHIn M.carrier → AllPic (A M) → ∀ (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (A M) (ZFSet.mem_insert _ _)) G),
      InvariantValues (M.extend _ hG).carrier s b d c n B P) (power : Bool) :
    ∃ N : CTM.{u}, (withTree power s b d c n B P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  have hAll : AllPic (A M) := (hA M).stage
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (A M) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hCH hG (hAr M).cofinally
  obtain ⟨T, hTM, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hT := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    (hAs M).stage γ hγ K hK H hH T (subset_genericExtension _ hK.one_mem hTM)) hTM hTS _
      (ZFSet.mem_insert _ _) G hG
  obtain ⟨N, hN, hWN, h⟩ := exists_withTree_noNewAleph1Sequences power _
    ((h M hCH hAll G hG).cell_withTree true hc
      (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl))))
    ⟨T, subset_genericExtension _ hG.one_mem hTM, hT⟩ hc
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hWN.existsFullSystemIn (existsFullSystemIn_iteration
    hM.diamond hAll.proper (hAk M).stage hG)).existsCompactDenseSystemIn⟩

/-- **`𝔰 = 𝔟 = non(ℳ) = ℵ₁ < cov(ℳ)` with a Souslin tree and a countably compact dense system.** The
model is an iteration of Cohen forcing. It has a Souslin tree, no uncountable `Q`-sets and a
countably compact dense system of neighbourhoods on `ω₁`, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_cohen_tree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  refine exists_tree_compactDenseSystem (fun M ↦ cohenSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_cohen_isPicIn M _ _) (fun M ↦ supplies_cohen_addsReal M _ _)
    (fun M ↦ supplies_cohen_preservesSouslin M _ _) (fun _ ↦ supplies_cohen_keepsFull _ _)
    (fun M hCH hAll G hG ↦ ?_) power
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier :=
    csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
      (supplies_cohen_rowPreserving M aleph2In_mem isOrdinal_aleph2In).stage
      (ZFSet.mem_insert _ _) hG
  have hcov := hAll.not_meagreCovering hCH hG (supplies_cohen_addsCohen M _ _).cofinally
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  exact .of_large
    (iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
    (iff_of_false Bool.false_ne_true (not_not_intro hb))
    (iff_of_true rfl hcov) (iff_of_false Bool.false_ne_true (not_not_intro hn))
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
    (not_borelIn_of_boundingNumberEqAleph1In hb)

/-- **`𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)` with a Souslin tree and a countably compact dense system.** The
model is an iteration of the forcing with narrow sets. It has a Souslin tree, no uncountable
`Q`-sets and a countably compact dense system of neighbourhoods on `ω₁`, with either value of
`2^ℵ₁ > 𝔠`. -/
theorem realised_narrow_tree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  refine exists_tree_compactDenseSystem (fun M ↦ narrowSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_narrow_isPicIn M _ _) (fun M ↦ supplies_narrow_addsReal M _ _)
    (fun M ↦ supplies_narrow_preservesSouslin M _ _) (fun M ↦ supplies_narrow_keepsFull M _ _)
    (fun M hCH hAll G hG ↦ ?_) power
  have hcov := hAll.not_meagreCovering hCH hG (supplies_narrow_addsCohen M _ _).cofinally
  have hn := hAll.not_meagreUniformity hCH hG (supplies_narrow_makesMeagre M _ _).cofinally
  obtain ⟨p, hpM, hp⟩ := exists_tripleCode (V := M.carrier)
  obtain ⟨hb, hs⟩ := csIter_bounding_splitting hCH hAll.proper isLimitOrdinal_aleph2In.2.2 hpM hp
    (supplies_narrow_rowPreservingOn M aleph2In_mem isOrdinal_aleph2In hpM hp).stage
    (ZFSet.mem_insert _ _) hG
  exact .of_large (iff_of_true rfl hs) (iff_of_false Bool.false_ne_true (not_not_intro hb))
    (iff_of_true rfl hcov) (iff_of_true rfl hn)
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
    (not_borelIn_of_boundingNumberEqAleph1In hb)

/-- **`𝔡 = ℵ₁ < non(ℳ)` with a partition and a Souslin tree, with a countably compact dense
system.** The model is an iteration of the forcing with wide trees. It has a partition of the Cantor
space into `ℵ₁` closed sets, a Souslin tree, no uncountable `Q`-sets and a countably compact dense
system of neighbourhoods on `ω₁`, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_partition_uniformity_tree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  refine exists_tree_compactDenseSystem (fun M ↦ wideSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_wide_isPicIn M _ _)
    (fun M ↦ (supplies_wide_makesMeagre M _ _).mono fun _ _ ↦ addsReal_of_makesMeagre)
    (fun M ↦ supplies_wide_preservesSouslin M _ _) (fun _ ↦ supplies_wide_keepsFull _ _)
    (fun M hCH hAll G hG ↦ ?_) power
  obtain ⟨C, B, A, e, X, h⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨Y, hY, hYJ⟩ := h.withParam (nodeCode_mem M)
  have hP := hY.closedPartitionIn hAll.proper
    (PartitionTight.supplies_wide_preservesLines M aleph2In_mem isOrdinal_aleph2In hYJ).stage hG
  exact .of_dominating
    (not_not.mp fun hd ↦ not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd hP)
    (iff_of_true rfl (hAll.not_meagreUniformity hCH hG
      (supplies_wide_makesMeagre M _ _).cofinally)) (iff_of_true rfl hP)

end TopologyByExample.Forcing
