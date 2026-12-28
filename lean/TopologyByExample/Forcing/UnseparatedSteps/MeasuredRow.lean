/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.QSetHitting
public import TopologyByExample.Forcing.ThinSets.Schedule
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.FreePoints.MeasuredRow
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.MeasuredModel.Final
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Partition

/-!
# Free sequences with an uncountable `Q`-set, Borel's conjecture and `𝔰 = ℵ₁ < 𝔟`

We iterate the splitting posets with measured creatures, Laver forcing, the posets which add free
sequences and the small poset which destroys Souslin trees. The last two kinds of posets are totally
proper, so they keep `𝔰 = ℵ₁` and Borel's conjecture.

* `exists_qSet_measured_points`: a model with an uncountable `Q`-set and without Souslin trees, in
  which Borel's conjecture holds, `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, `𝔠 = 2^ℵ₁ = ℵ₂`, and every splitting
  relation of being far has a free sequence of length `ω₁`. The same model satisfies localisation
  below one bound and the principle on sequentially compact families.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation LaverAlternation CompactPoints
open FarRelationRows hiding withTree
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}}

/-- Three compactness principles with Borel's conjecture, a Q-set and small splitting. -/
theorem exists_qSet_measured_points :
    ∃ N : CTM.{u}, (withQSet true true true false true true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧
      ¬ SmallHittingSubfamiliesIn N.carrier ∧ ThinSetPrincipleIn N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨B⟩, hb, hB⟩ := exists_pointGround.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hBk := hB.isClearBook.isBookkeeping
  obtain ⟨U, D, F, s, hs, hD, hF, h𝒲, h𝓑⟩ := MeasuredModel.exists_measured_with_bounds hCH
  let T := mix (laverIterSpec M) (ThinSets.schedule B) (available_mem hb)
  have hf := ThinSets.filler_schedule (B := B)
  have hT : F.IsLocalizing T :=
    .mix (available_mem hb) (isLocalizing_laver F) (hf.isPartner F).toIsLocalizing
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (F.withSplitting hb T)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic hb
  have hcof {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (h : Supplies (laverIterSpec M) Φ ∨ Supplies (smallTreeSpec M) Φ) :
      Cofinally (F.withSplitting hb T) Φ :=
    hB.cofinally_mixed hb (tasks_mem hb) (fun _ hf ↦ sameStage_tree_of_free hf)
      hB.isClearBook.notMem_tasks h
  have hL := hcof (.inl supplies_laver)
  have htree := not_existsBinarySouslinTreeIn_of_smallTree hAll hCH
    (fun _ h ↦ hcof (.inr h)) hG
  have hI : Supplies T fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier,
      IsIterand F N hN Q ∨ RowHitting.TotallyProper N.carrier Q :=
    supplies_mix (available_mem hb)
      (supplies_laver.mono fun _ _ h _ ↦ .inl (.laver h))
      (hf.total.mono fun _ _ h _ ↦ .inr h)
  obtain ⟨hs, hBo⟩ := MeasuredModel.splitting_and_borel_of_totallyProper splittingKeeps hCH hD hF
    hAll (.mix _ (fun _ _ hcc hs ↦ F.E.names_small hcc hs F.small F.size) hT.small)
    (fun γ hγ K hK ↦ F.withSplitting_stage hb (F.E.supplies_spec hb
      fun N hN _ _ hd hg _ ↦ .inl (.split hd hg rfl)) hI hγ hK _)
    (fun α hα ↦ (hL α hα).imp fun _ ⟨hβ, hαβ, h⟩ ↦ ⟨hβ, hαβ, h hβ⟩) hG
  have hbd := hAll.not_bounding hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := hL α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ h hβ K hK ▸ addsDominating_laver⟩
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd
  obtain ⟨hQ, hcov, hc, hp⟩ := hT.last_model_of_not_ch hb hGCH hBk.1 hBk.2 hG fun h ↦
    hn (exists_notMeagre h)
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M.extend _ hG, holds_withQSet ?_ (iff_of_true rfl htree) hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov), hc,
    hT.oneBoundLocalizationIn h𝒲 h𝓑 hCH hb hG,
    hAll.not_smallHittingSubfamiliesIn hCH hG (ar_labels D)
      (hT.cofinally_avoidsThin hb hBk h𝒲 h𝓑 hF),
    ThinSets.points (B := B) hAll hGCH (hT.small_conditions hb hCH) hG
      (sameStage_of_not_isFree hb hB)⟩
  constructor <;> simp [withQSet, withTree, *]

/-- Free sequences with an uncountable `Q`-set, Borel's conjecture and `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`. -/
theorem exists_qSet_measured_free :
    ∃ N : CTM.{u}, (withQSet true true true false true true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier :=
  let ⟨N, h, hc, _, _, _, hf, _⟩ := exists_qSet_measured_points.{u}
  ⟨N, h, hc, hf⟩

assert_standard_axioms exists_qSet_measured_points

end TopologyByExample.Forcing.FarQSetRows
