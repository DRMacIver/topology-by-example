/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.PartitionLocalization.Spec
public import TopologyByExample.Forcing.JointProfiles.QSets
public import TopologyByExample.Forcing.JointProfiles.OneBoundInternal
import TopologyByExample.Forcing.JointProfiles.SplittingNoPartition
import TopologyByExample.Forcing.JointProfiles.OneBoundModels
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.PartitionQSet.Uniformity
import TopologyByExample.Forcing.PartitionTight.SouslinFree
import TopologyByExample.Forcing.PartitionTight.Wide

/-!
# Localisation below one bound with a partition into closed sets and `𝔡 = ℵ₁ < non(ℳ)`

The posets of fat trees make the reals of the ground model meagre, give bounding extensions,
preserve Souslin trees and the lines of a partition of Cantor space, and localise functions for the
widths and bounds of the ground model. We use them in countable support iterations of length `ω₂` in
place of wide trees. In the last models `𝔡 = ℵ₁ < non(ℳ)`, Cantor space is a union of `ℵ₁` disjoint
nonempty closed sets, and localisation below one bound holds.

* Over a model of `2^ℵ₁ > ℵ₂` the iteration gives `2^ℵ₁ > 𝔠`, with a Souslin tree of the ground
  model, or without Souslin trees if posets which destroy them are used at the odd stages. A last
  step gives `2^ℵ₁ = 𝔠` without adding an uncountable `Q`-set.
* With the coding forcings at the stages of a bookkeeping function there is an uncountable `Q`-set,
  with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open ProperPreservation PartitionLocalization
open PartitionForcing hiding stagePoset

namespace PartitionLocalization

variable {M : CTM.{u}}

/-- Iterands with the slalom property localise functions. -/
theorem supplies_localizes_of_slalom {A : CSIterSpec M (aleph2In M.carrier)}
    (h : SuppliesSlalom A) : Supplies A (Localizes M) := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK H hH
  exact CreatureModel.localizesIn_of_slalom (V := (M.extend P hK).carrier)
    (subset_genericExtension P hK.one_mem) (h β hβ P ho Q h₁ h₂ h₃ K hK H hH) _ _

/-- If all iterands localise functions, then localisation below one bound holds in the last
model. -/
theorem oneBoundLocalizationIn_of_stages {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S)
    (hL : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      Localizes M (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    OneBoundLocalizationIn (M.extend _ hG).carrier :=
  (CreatureQSet.localizesIn_iteration (fun _ hb ↦ hb.1) (fun _ hb ↦ hb.pow)
    ⟨_, CreatureQSet.bound_P⟩ hAll.proper hL
    (ZFSet.mem_insert_of_mem _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)) (ZFSet.mem_insert _ _)
    hG).oneBoundLocalizationIn (subset_genericExtension _ hG.one_mem) hCH
      (PartitionForcing.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG)

/-- A partition of the ground model whose lines are preserved by the posets of fat trees. -/
theorem exists_lines (hCH : CHIn M.carrier) (E : CreatureQSet.Params M.carrier) :
    ∃ C B A e X, PartitionQSet.Lines M.carrier C B A e X ∧
      ∀ {b : ZFSet.{u}} (hb : b ∈ M.carrier), Supplies (fatSpec E hb) fun N Q ↦
        PartitionTight.PreservesLines N.carrier Q C (PartitionTight.Index M.carrier) B X := by
  obtain ⟨C, B, A, e, _, L⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨X, L, hX⟩ := L.withParam (code_mem E)
  exact ⟨C, B, A, e, X, L, fun hb ↦ supplies_preservesLines E hb hX⟩

/-- **Localisation below one bound with a partition, a Souslin tree and `𝔡 = ℵ₁ < non(ℳ)`, with the
profile.** The model `N` is obtained by a last step from the extension of `M` by the iteration with
the posets of fat trees. -/
theorem exists_partition_localization_tree (power : Bool) :
    ∃ (M : CTM.{u}) (E : CreatureQSet.Params M.carrier) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M (fatSpec E hb) (ZFSet.mem_insert _ _)) G)
      (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  obtain ⟨E⟩ := CreatureQSet.exists_params hCH
  have hb := empty_mem M.carrier
  obtain ⟨C, B, A, e, X, L, hX⟩ := exists_lines hCH E
  have hAll : AllPic (fatSpec E hb) := (supplies_isPicIn E hb).stage
  have hm := (supplies_makesMeagre E hb).stage
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (fatSpec E hb) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hCH hG fun α hα ↦ ⟨α, hα, fun _ h ↦ h, fun hβ K hK ↦
    PartitionPromise.addsReal_of_makesMeagre (hm α hβ K hK)⟩
  have hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
    (bounding_iteration hAll.proper (fun γ hγ K hK _ hH ↦
      (supplies_givesBounding E hb).stage γ hγ K hK _ hH) _
        (ZFSet.mem_insert _ _) G hG).dominatingNumberEqAleph1In
        (subset_genericExtension _ hG.one_mem) hCH
          (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG)
  have hv : InvariantValues (M.extend _ hG).carrier true false false false true false true :=
    .of_dominating hd
      (iff_of_true rfl (hAll.not_meagreUniformity hCH hG fun α hα ↦
        ⟨α, hα, fun _ h ↦ h, fun hβ K hK ↦ hm α hβ K hK⟩))
      (iff_of_true rfl (L.closedPartitionIn hAll.proper (hX hb).stage hG))
  obtain ⟨T, hTM, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hT := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    (supplies_preservesSouslin E hb).stage γ hγ K hK H hH T
      (subset_genericExtension _ hK.one_mem hTM)) hTM hTS _ (ZFSet.mem_insert _ _) G hG
  obtain ⟨N, hN, h⟩ := exists_withTree_of_power power _ (hv.cell_withTree true hc
    (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl))))
    ⟨T, subset_genericExtension _ hG.one_mem hTM, hT⟩ hc
  exact ⟨M, E, _, hb, G, hG, N, hM, hc, hN, h, hN.continuumEqAleph2In hc,
    hN.sameReals.oneBoundLocalizationIn (oneBoundLocalizationIn_of_stages hAll
      (supplies_localizes E hb).stage hCH hG)⟩

/-- **Localisation below one bound with a partition, Souslin's hypothesis and `𝔡 = ℵ₁ < non(ℳ)`,
with the profile.** The posets of fat trees alternate with the poset destroying Souslin trees. The
model `N` is obtained by a last step from the extension of `M`. -/
theorem exists_partition_localization_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (E : CreatureQSet.Params M.carrier) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (souslinFree (fatSpec E hb)) (ZFSet.mem_insert _ _)) G)
      (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  obtain ⟨E⟩ := CreatureQSet.exists_params hCH
  have hb := empty_mem M.carrier
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  obtain ⟨C, B, A, e, X, L, hX⟩ := exists_lines hCH E
  have hA := supplies_isPicIn E hb
  have hm := supplies_makesMeagre E hb
  have hAll : AllPic (souslinFree (fatSpec E hb)) := allPic_souslinFree hA
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree (fatSpec E hb))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hL := fun γ (hγ : γ ∈ aleph2In M.carrier) K hK ↦
    PartitionPromise.alternate_stage (supplies_localizes E hb)
      (supplies_localizes_of_slalom ((supplies_treePoset_totallyProper hκ ho).mono
        fun _ _ h _ hH ↦ slalom_of_totallyProper h hH)) hγ (K := K) hK
  have hc := hAll.continuumEqAleph2In hCH hG
    (hm.mono fun _ _ ↦ PartitionPromise.addsReal_of_makesMeagre).cofinally_left
  have hS := hAll.not_existsBinarySouslinTreeIn hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := (supplies_treePoset_destroys (M := M) hκ ho).cofinally_right
      (A := fatSpec E hb) α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ h hβ K hK
      (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩
  have hv : InvariantValues (M.extend _ hG).carrier true false false false true false true :=
    .of_dominating (PartitionPromise.alternate_dominatingNumberEqAleph1In hCH hAll
        (supplies_givesBounding E hb) (PartitionPromise.supplies_treePoset_givesBounding _ _) hG)
      (iff_of_true rfl (hAll.not_meagreUniformity hCH hG hm.cofinally_left))
      (iff_of_true rfl (PartitionTight.souslinFree_closedPartitionIn hA L (hX hb) hG))
  obtain ⟨N, hN, h⟩ := exists_withoutTree_of_power power _ (hv.cell_withoutTree true hc
    (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)))) hS hc
  exact ⟨M, E, _, hb, G, hG, N, hM, hc, hN, h, hN.continuumEqAleph2In hc,
    hN.sameReals.oneBoundLocalizationIn (oneBoundLocalizationIn_of_stages hAll hL hCH hG)⟩

/-- **Localisation below one bound with a partition, an uncountable `Q`-set and
`𝔡 = ℵ₁ < non(ℳ)`, with the profile.** The model is an iteration of coding forcings, of posets of
fat trees and of Souslin trees. The argument says whether there are no Souslin trees. -/
theorem exists_partition_localization_qSet (sh : Bool) :
    ∃ (M : CTM.{u}) (D : Ground M.carrier) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (PartitionQSet.withCodes D hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ IsBackdrop T ∧
      (withQSet true false false false true false true sh).Holds (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      OneBoundLocalizationIn (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨E⟩ := CreatureQSet.exists_params hCH
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book (hM.gch rfl)
  have hf := isFunction_of_isFunc hbf
  obtain ⟨C, B, A, e, X, L, hX⟩ := exists_lines hCH E
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  let R := fatSpec E hb
  have hR : IsBackdrop R := isBackdrop_fatSpec E hb
  have hRm := supplies_makesMeagre E hb
  obtain ⟨T, hT, hTL, hTl, h⟩ : ∃ T, IsBackdrop T ∧
      (Supplies T fun N Q ↦
        PartitionTight.PreservesLines N.carrier Q C (PartitionTight.Index M.carrier) B X) ∧
      Supplies T (Localizes M) ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (PartitionQSet.withCodes D hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) ∧
      Cofinally (PartitionQSet.withCodes D hb T) MakesMeagre := by
    have hs {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hβb : ZFSet.pair β ∅ ∈ b) :
        β ∉ PartitionQSet.codes M b := fun h ↦
      ZFSet.notMem_empty _ ((PartitionQSet.mem_codes hf hβ hβb).mp h).1
    cases sh
    · refine ⟨R, hR, hX hb, supplies_localizes E hb, fun G hG ↦
        ⟨iff_of_false Bool.false_ne_true (not_not_intro
          (existsSouslinTree_of_stages hM (PartitionQSet.allPic_withCodes D hb hR)
            (fun γ hγ K hK ↦ PartitionQSet.withCodes_stage D hb
              (supplies_task_preservesSouslin D hb) (supplies_preservesSouslin E hb) hγ hK) hG)),
          fun α hα ↦ ?_⟩⟩
      obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
      exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ hRm hβ (hs hβ hβb) hK⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hT := hR.withTrees hb hk
      refine ⟨_, hT, supplies_withTrees hb hk (PartitionQSet.supplies_tree_preservesLines M hk hb C
        (PartitionTight.Index M.carrier) B X) (hX hb), supplies_withTrees hb hk
          (supplies_localizes_of_slalom (supplies_tree_slalom M hk hb)) (supplies_localizes E hb),
        fun G hG ↦ ⟨iff_of_true rfl
          (not_existsBinarySouslinTreeIn_of_trees hb hk hkf (PartitionQSet.allPic_withCodes D hb hT)
            hCH (PartitionQSet.small_withCodes D hb hT hCH)
            (PartitionQSet.usesTrees_withCodes D hb R hk hf) hbf hbs hG), fun α hα ↦ ?_⟩⟩
      obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
      refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
      have hs := hs hβ hβb
      have ht : β ∉ tagged M b := fun h ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp h)
      refine hRm β hβ _ rfl _ ?_ ?_ ?_ K hK
      · exact (csIterStageQ_QP _ hβ).trans (by
          simp only [PartitionQSet.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
          rfl)
      · exact (csIterStageQ_Qle _ hβ).trans (by
          simp only [PartitionQSet.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
          rfl)
      · exact (csIterStageQ_Qone _ hβ).trans (by
          simp only [PartitionQSet.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
          rfl)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (PartitionQSet.withCodes D hb T)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hc, hp, hd⟩ :=
    PartitionQSet.withCodes_last_model D hb hT L.setting (hM.gch rfl) hbf hbs hG
  have hAll := PartitionQSet.allPic_withCodes D hb hT
  have hP := L.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦
    PartitionQSet.withCodes_preservesLines D hb L.params hf hTL hγ hK) hG
  obtain ⟨htree, hm⟩ := h G hG
  exact ⟨M, D, b, hb, T, G, hG, hM, ⟨hbf, hbs⟩, hT,
    (InvariantValues.of_dominating hd (iff_of_true rfl (hAll.not_meagreUniformity hCH hG hm))
      (iff_of_true rfl hP)).holds_withQSet hc hQ
        (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
          (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd)) htree, hc,
    oneBoundLocalizationIn_of_stages hAll (fun γ hγ K hK ↦ PartitionQSet.withCodes_stage D hb
      (supplies_localizes_of_slalom (supplies_task_slalom D hb)) hTl hγ hK) hCH hG⟩

end PartitionLocalization

namespace UniverseProfile

/-- The profile with a Souslin tree, a partition and `𝔡 = ℵ₁ < non(ℳ)`, with `2^ℵ₁ > 𝔠` (if `power`
is true) or `2^ℵ₁ = 𝔠`, together with localisation below one bound. -/
theorem exists_partition_uniformity_localization (power : Bool) : ∃ N : CTM.{u},
    (withTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, E, b, hb, G, hG, N, -, -, -, h⟩ := exists_partition_localization_tree.{u} power
  exact ⟨N, h⟩

/-- The profile without Souslin trees, with a partition and `𝔡 = ℵ₁ < non(ℳ)`, together with
localisation below one bound. -/
theorem exists_partition_uniformity_noTree_localization (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, E, b, hb, G, hG, N, -, -, -, h⟩ := exists_partition_localization_noTree.{u} power
  exact ⟨N, h⟩

/-- An uncountable `Q`-set with a partition and `𝔡 = ℵ₁ < non(ℳ)`, together with localisation below
one bound. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_partition_uniformity_localization (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false false false true false true sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, D, b, hb, T, G, hG, -, -, -, h⟩ := exists_partition_localization_qSet.{u} sh
  exact ⟨_, h⟩

assert_standard_axioms exists_partition_uniformity_localization
assert_standard_axioms exists_partition_uniformity_noTree_localization
assert_standard_axioms exists_qSet_partition_uniformity_localization

end UniverseProfile

end TopologyByExample.Forcing
