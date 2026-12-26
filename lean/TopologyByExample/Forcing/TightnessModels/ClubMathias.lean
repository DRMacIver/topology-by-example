/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
public import TopologyByExample.Forcing.TightnessModels.UniformisingTowerIn
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.LaverAlternation.Souslin
import TopologyByExample.Forcing.Mathias.Basic
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.TightnessModels.ClubMeasured
import TopologyByExample.Forcing.TightnessModels.MathiasSouslin
import all TopologyByExample.Forcing.BoundedQSet.Separate
import all TopologyByExample.Forcing.CreatureModel.Model
import all TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.JointProfiles.CreatureQSets
import all TopologyByExample.Forcing.TightnessModels.FamilyTasks

/-!
# Uniformising towers with an uncountable `Q`-set, Borel's conjecture and large `𝔰`

We iterate Laver forcing, Mathias forcing and splitting posets with measured creatures. This gives a
model with an uncountable `Q`-set, Borel's conjecture, `cov(ℳ) = ℵ₁` and `𝔰 > ℵ₁`. At some of the
stages without a task we use the posets which code relations on the differences of a tower of the
ground model, so there is a uniformising tower in the last model.

Mathias forcing adds an infinite set which no set of the ground model splits, so the measured base
of the ground model does not give a splitting family in the last model. But the one-step
property for points holds in all models in which the families of functions avoid the slaloms of the
ground model, and Mathias forcing has it by the Laver property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open CreatureModel ProperPreservation LaverAlternation MeasuredModel LevelCoding
open TowerCoding (ServesFreeStages exists_servesFreeStages towerStages_mem mem_towerStages)
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding part part_mem

namespace LevelCoding

variable {M : CTM.{u}} {F : SplittingPoset M} {A B : CSIterSpec M (aleph2In M.carrier)}

/-- Two iterations can be mixed at the stages without a task. -/
theorem isLocalizing_mix {E : ZFSet.{u}} (hE : E ∈ M.carrier) (hA : F.IsLocalizing A)
    (hB : F.IsLocalizing B) : F.IsLocalizing (mix A B hE) where
  pic := CreatureTower.supplies_mix _ hA.pic hB.pic
  localizes := CreatureTower.supplies_mix _ hA.localizes hB.localizes
  small γ P hcc hs := by
    by_cases h : γ ∈ E
    · simp only [mix, ite_eq_left h]
      exact hA.small γ P hcc hs
    · simp only [mix, ite_eq_right h]
      exact hB.small γ P hcc hs

/-- Mathias forcing can be used at the stages without a task. -/
theorem isLocalizing_mathias : F.IsLocalizing (mathiasIterSpec M) where
  pic := supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias
  localizes β hβ P ho Q h₁ h₂ h₃ K hK H hH :=
    ((supplies_mathias_hasLaverProperty β hβ P ho Q h₁ h₂ h₃ K hK H hH).of_subset
      (subset_genericExtension P hK.one_mem)).localizesIn _ _
  small _ _ hcc hs _ hτ := small_niceName hcc hs hτ

/-- The stages at which the bookkeeping gives the set `{{∅}}`. -/
noncomputable def markedStages (M : CTM.{u}) (b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ZFSet.pair β {{∅}} ∈ b) (aleph2In M.carrier)

private theorem mark_mem : ({{∅}} : ZFSet.{u}) ∈ M.carrier :=
  singleton_mem (singleton_mem (empty_mem _))

/-- The set of the marked stages belongs to the model. -/
theorem markedStages_mem {b : ZFSet.{u}} (hb : b ∈ M.carrier) : markedStages M b ∈ M.carrier := by
  have he := mark_mem (M := M)
  exact sep_mem_of_definable (by zfdef) aleph2In_mem

end LevelCoding

namespace UniverseProfile

/-- **Uniformising towers with an uncountable `Q`-set, Borel's conjecture and
`cov(ℳ) = ℵ₁ < 𝔰, 𝔟, 𝔡, non(ℳ)`.** The argument says whether there are no Souslin trees. -/
theorem exists_qSet_mathias_uniformisingTower (sh : Bool) : ∃ N : CTM.{u},
    (withQSet false true true false true true false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsUniformisingTowerIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨U, K, hK, -⟩ := exists_measuredClubData hCH
  obtain ⟨F, h𝒲, h𝓑, -, s, hs, hF⟩ := exists_splittingPoset_fullDescribed hK.facts
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s
  obtain ⟨b, hb, b', hb', hB, hfree⟩ := exists_servesFreeStages (hM.gch rfl)
  have hE := markedStages_mem (M := M) hb'
  let W := mix (mathiasIterSpec M) (laverIterSpec M) hE
  have hR := isLocalizing_withClubs K hσ hs hb' h𝒲 h𝓑
    (isLocalizing_mix hE isLocalizing_mathias (isLocalizing_laver F))
  let Ψ (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
    ∀ hN : M.carrier ⊆ N.carrier, IsClubIterand F K N hN Q ∨ Q = mathiasPoset N.carrier
  have hRI : Supplies (withClubs K hσ hs hb' W) Ψ := supplies_withClubs K hσ hs hb'
    ((supplies_clubSpec_isClubIterand hσ hs hb').mono fun _ _ h hN ↦ .inl (h hN))
    (CreatureTower.supplies_mix _ (supplies_mathias.mono fun _ _ h _ ↦ .inr h)
      (supplies_laver.mono fun _ _ h _ ↦ .inl (.inl (.laver h))))
  have hW : Supplies W PreservesSouslin := CreatureTower.supplies_mix _
    (supplies_mathias.mono fun N _ h ↦ h ▸ preservesSouslin_mathias N)
    (supplies_laver.mono fun N _ h ↦ h ▸ preservesSouslin_laver N)
  obtain ⟨T, hT, hTI, h, hS⟩ : ∃ T, F.IsLocalizing T ∧ Supplies T Ψ ∧ (∀ G
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier)) ∧
      ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
        SameStage (F.withSplitting hb T) (withClubs K hσ hs hb' W) β := by
    cases sh
    · exact ⟨_, hR, hRI, fun G hG ↦ iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_withSplitting hb hM hR
          (supplies_withClubs_preservesSouslin K hσ hs hb' hW) hG)),
        fun β hβ h ↦ sameStage_withSplitting hb hB hβ h⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hT := isLocalizing_withTrees hb hk hR
      exact ⟨_, hT, supplies_withTrees hb hk
        ((supplies_treeSpec_isClubIterand hb hk).mono fun _ _ h hN ↦ .inl (h hN)) hRI,
        fun G hG ↦ iff_of_true rfl (no_souslinTree_withTrees hb hk hT hkf hCH hB hG),
        fun β hβ h ↦ (sameStage_withSplitting hb hB hβ h).trans
          (sameStage_withTrees hb hk hB hβ h)⟩
  -- Laver forcing and Mathias forcing are used at arbitrarily late stages.
  have hmark : ({{∅}} : ZFSet.{u}) ∈ PartitionForcing.Small M.carrier :=
    small_insert (small_insert small_empty small_empty) small_empty
  have h01 : (∅ : ZFSet.{u}) ∉ ({{∅}} : ZFSet.{u}) := fun h ↦
    ZFSet.notMem_empty _ (ZFSet.mem_singleton.mp h ▸ ZFSet.mem_singleton.mpr rfl)
  have hlate {x : ZFSet.{u}} (hx : x ∈ PartitionForcing.Small M.carrier) (h0 : ∅ ∉ x) :
      ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b' ∧
        SameStage (F.withSplitting hb T) W β := fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, hβb, hβb'⟩ := hfree.2 x hx α hα
    exact ⟨β, hβ, hαβ, hβb', (hS β hβ hβb).trans (.mix_right (towerStages_mem hb')
      (mt (mem_towerStages hfree.1 hβ hβb').mp h0))⟩
  have hlav : LaverStages (F.withSplitting hb T) := fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, hx, h⟩ := hlate small_empty (ZFSet.notMem_empty _) α hα
    refine ⟨β, hβ, hαβ, fun L hL ↦ (h.trans (.mix_right hE fun he ↦ ?_)).stage supplies_laver hβ hL⟩
    have he : (∅ : ZFSet.{u}) = {{∅}} := hfree.1.2 _ _ _ hx (ZFSet.mem_sep.mp he).2
    exact ZFSet.notMem_empty _ (he ▸ ZFSet.mem_singleton.mpr rfl)
  have hmat : Cofinally (F.withSplitting hb T) fun N Q ↦ Q = mathiasPoset N.carrier :=
    fun α hα ↦ by
      obtain ⟨β, hβ, hαβ, hx, h⟩ := hlate hmark h01 α hα
      exact ⟨β, hβ, hαβ, fun hβ L hL ↦ (h.trans (.mix_left hE
        (ZFSet.mem_sep.mpr ⟨hβ, hx⟩))).stage supplies_mathias hβ hL⟩
  have hcof {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (h : ∀ N : CTM.{u}, Φ N (mathiasPoset N.carrier)) :
      Cofinally (F.withSplitting hb T) Φ := fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h'⟩ := hmat α hα
    exact ⟨β, hβ, hαβ, fun hβ L hL ↦ h' hβ L hL ▸ h _⟩
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have htree := h G hG
  have hAll := hT.allPic hb
  have hbd := hAll.not_bounding hCH hG (hcof fun _ ↦ addsDominating_mathias)
  have hsp := hAll.not_splitting hCH hG (hcof fun _ ↦ addsUnsplit_mathias)
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd
  obtain ⟨hQ, hcov, hc, hp⟩ := hT.last_model_of_not_ch hb (hM.gch rfl) hB.1 hB.2 hG fun h ↦
    hn (exists_notMeagre h)
  have hBo := borelIn_of_clubStages_or (finSeqs_mem_of_mem omega_mem) hCH hK hF hAll hlav
    (fun γ hγ L hL ↦ (F.withSplitting_stage hb (Φ := Ψ)
      (F.E.supplies_spec hb fun _ _ _ _ hd hg _ ↦ .inl (.inl (.split hd hg rfl))) hTI hγ hL
        (subset_genericExtension _ hL.one_mem)).imp_right fun h ↦ by
          rw [h]
          exact ⟨hasLaverProperty_mathias, fun p hp ↦ by
            obtain ⟨t, A, -, rfl⟩ := mem_mathiasP.mp hp
            exact ZFSet.sep_subset⟩)
    (avoidsAlong_withSplitting h𝒲 h𝓑 hb hT) hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨_, holds_withQSet ?_ htree hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov), hc,
    existsUniformisingTowerIn_withSplitting K hσ hs hb hb' hCH h𝒲 h𝓑 hT hfree hS hG⟩
  constructor <;> simp [withQSet, withTree, *]

assert_standard_axioms exists_qSet_mathias_uniformisingTower

end UniverseProfile

end TopologyByExample.Forcing
