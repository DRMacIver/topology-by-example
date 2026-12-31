/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Delayed
public import TopologyByExample.Forcing.ThinSets.Schedule
public import TopologyByExample.Forcing.UnseparatedSteps.Iterate
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.CreatureTower.Escape
import TopologyByExample.Forcing.CreatureTower.Gaps
import TopologyByExample.Forcing.CreatureTower.Model
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.JointProfiles.CreatureQSets
import TopologyByExample.Forcing.JointProfiles.OneBoundTower
import TopologyByExample.Forcing.NoNewReals.Total
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.Universe.Partition

/-!
# Unseparated steps with Borel's conjecture, a Q-set and a large splitting number

In both models the splitting posets use a family with a reserved digit
for separating indices, so they preserve escapes. The Mathias forcing
relative to the coideal of the tower also preserves escapes. With a
Souslin tree use Miller forcing at the remaining stages. For the model
without a Souslin tree we also obtain three compactness principles.

For this second case, in each block reserve the first five stages for the compactness
principles and use the subsequent odd stages for Mathias forcing over
the tower. Splitting tasks at the intervening unreserved even stages
can then read the previous coordinate. All other stages are totally
proper, so that they leave selectivity and localisation intact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation CompactPoints StageReflect CreatureTower
open FarRelationRows hiding withTree
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {b : ZFSet.{u}} {T : CSIterSpec M (aleph2In M.carrier)}

/-- Fillers localise for all bounds, including those obtained from a tower. -/
theorem IsFiller.towerPartner (hT : IsFiller T) : SplittingAlong.IsPartner T where
  pic := hT.pic
  small := hT.small
  localizes _ β hβ P ho Q h₁ h₂ h₃ K hK H hH :=
    localizesIn_of_slalom (V := (M.extend P hK).carrier) (subset_genericExtension P hK.one_mem)
      (hT.suppliesSlalom β hβ P ho Q h₁ h₂ h₃ K hK H hH) _ _

/-- Scheduling the tower on the unreserved odd stages. -/
theorem IsFiller.runsTower (hT : IsFiller T) {D : Params M.carrier} (F : SplittingAlong D)
    (hb : b ∈ M.carrier) (hf : FollowsTower M (towerStages M) b) :
    RunsTower (mix (towerSpec M towerStages_mem) (F.oddSpec hb T) towerStages_mem)
      (towerStages M) (towerStages M) := by
  refine hf.runsTower hb towerStages_mem hT.towerPartner (supplies_towerSpec_isPicIn _)
    (fun _ _ hcc hs ↦ towerSpec_small _ hcc hs) ?_ ?_
  · refine (usesSteps_towerSpec towerStages_mem ((hT.towerPartner.pic_odd hb).mono
      fun _ _ h ↦ IsPicIn.proper h)).of_gaps
        (fun _ hγ ↦ towerStages_cofinal (isOrdinal_aleph2In.isTransitive _ hγ)) ?_
    intro β hβ hn h K hK
    have ht : β ∉ tasks M b := fun ht ↦
      let ⟨ξ, hξ, he⟩ := hf.pred β hβ hn ht
      h ξ hξ he
    exact (SameStage.stage (.trans (.mix_right _ hn) (.mix_right _ ht))
      hT.total hβ hK).hasMasters.noNew
  · intro α hα
    obtain ⟨β, hβ, hmem, h⟩ := towerStages_cofinal (M := M) (fun _ hx ↦ hx)
      isLimitOrdinal_aleph2In.2.2 α hα
    exact ⟨β, hβ, (isOrdinal_aleph2In.mem hβ).isTransitive _ h, hmem⟩

private theorem tower_steps {S : CSIterSpec M (aleph2In M.carrier)}
    {E O : ZFSet.{u}} {D : Params M.carrier} {F : SplittingAlong D} {hb : b ∈ M.carrier}
    (hS : RunsTower S E O) (hGCH : GCHIn M.carrier) (ht : RunsTasks S E F hb)
    (he : Supplies S fun N Q ↦ TrivialInPowerRows.KeepsEscape N.carrier Q)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) {sh : Bool}
    (htree : sh ↔ ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier) :
    (withQSet false true true false true true false sh).Holds (finalModel hG).carrier ∧
      ContinuumEqAleph2In (finalModel hG).carrier ∧ OneBoundLocalizationIn (finalModel hG).carrier ∧
      UnseparatedStepsIn (finalModel hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨hQ, hBo, hcov, hn, hbd, hs, hc, hp⟩ := hS.last_model hGCH ht hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  obtain ⟨β, hβ, -, ho⟩ := hS.cofinal _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)
  refine ⟨holds_withQSet ?_ htree hQ
    (towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov), hc,
    hS.oneBoundLocalizationIn ⟨β, hβ, ho⟩ hS.allPic hCH hG (hS.capturesTower hS.outside hG),
    unseparatedStepsIn_of_keepsEscape hS.allPic hCH he hG⟩
  constructor <;> simp [withQSet, withTree, *]

/-- Unseparated steps with a Souslin tree, Borel's conjecture, a Q-set and large splitting. -/
theorem exists_qSet_borel_tree_steps :
    ∃ N : CTM.{u}, (withQSet false true true false true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧
      UnseparatedStepsIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨D, F, hesc⟩ := exists_escaping_tower (M := M) hM.ch
  obtain ⟨b, hb, hbf, hbs, -⟩ := exists_oddBook_empty (hM.gch rfl)
  have hT := SplittingAlong.isPartner_miller (M := M)
  have hA := isEvenPart_towerSpec (M := M)
  have hf := isFunction_of_isFunc hbf
  have hS := hA.runsTower (F := F) hb hT hf
  have ht := (IsEvenPart.follows (M := M) hf).runsTasks (F := F) (T := millerIterSpec M)
    (A := towerSpec M (evens_mem aleph2In_mem)) hb (evens_mem aleph2In_mem) hbs
  have he := hesc (evens_mem aleph2In_mem) hb (T := millerIterSpec M)
    (supplies_miller.mono fun _ _ h ↦ h ▸ RowHitting.rowPreserving_miller.keepsEscape)
  obtain ⟨W, hW, hWT⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  obtain ⟨G, hG, -⟩ := exists_generic M (full (F.iter hb (millerIterSpec M)))
    (ForcingPoset.one_mem_P _)
  exact ⟨_, tower_steps hS (hM.gch rfl) ht he hG (iff_of_false Bool.false_ne_true
    (not_not_intro ⟨W, ground_subset hG hW, hA.preserves_souslin hb hT
      supplies_miller_preservesSouslin hG hW hWT⟩))⟩

/-- Unseparated steps and three compactness principles under Souslin's hypothesis,
with Borel's conjecture, a Q-set and large splitting. -/
theorem exists_qSet_borel_points_steps :
    ∃ N : CTM.{u}, (withQSet false true true false true true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧
      UnseparatedStepsIn N.carrier ∧ ThinSetPrincipleIn N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier := by
  obtain ⟨M, hL, hD, -⟩ := exists_ctm_diamondStat.{u}
  have hGCH := gchIn_of_satisfies_axL hL
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨B⟩ := FarRelationRows.exists_book M hD
  obtain ⟨b, hb, hf, hlate, hfree⟩ := exists_delayed hGCH
  obtain ⟨D, F, hesc⟩ := exists_escaping_tower (M := M) hCH
  let S := mix (towerSpec M towerStages_mem) (F.oddSpec hb (ThinSets.schedule B)) towerStages_mem
  have hS : RunsTower S (towerStages M) (towerStages M) :=
    (ThinSets.filler_schedule (B := B)).runsTower F hb hf
  obtain ⟨G, hG, -⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have hu : ∀ β, ¬ IsFree M β → SameStage S (ThinSets.schedule B) β := by
    refine fun β hn ↦ (SameStage.mix_right _ ?_).trans (.mix_right _ ?_)
    · exact fun h ↦ hn (isFree_of_mem_towerStages h)
    · intro h
      obtain ⟨-, x, -, hx, -⟩ := ZFSet.mem_sep.mp h
      exact hn (hfree _ _ hx)
  have htree := not_existsBinarySouslinTreeIn_of_smallTree hS.allPic hCH
    (fun Φ hΦ α hα ↦ by
      obtain ⟨β, hβ, hαβ, ho, hx⟩ := hlate ∅ small_empty α hα
      have ht := fun h ↦ ((mem_tasks hf.func hβ hx).mp h).1 rfl
      exact ⟨β, hβ, hαβ, fun hβ K hK ↦ SameStage.stage
        (.trans (.mix_right _ ho)
          (.trans (.mix_right _ ht) (sameStage_tree_of_free (hfree _ _ hx)))) hΦ hβ hK⟩) hG
  have he := hesc towerStages_mem hb (T := ThinSets.schedule B)
    ((ThinSets.filler_schedule (B := B)).total.mono fun _ _ h ↦
      (RowHitting.TotallyProper.rowPreserving h).keepsEscape)
  obtain ⟨h, hc, hl, hu'⟩ := tower_steps hS hGCH (hf.runsTasks hb towerStages_mem hlate)
    he hG (sh := true) (iff_of_true rfl htree)
  exact ⟨_, h, hc, hl, hu', ThinSets.points hS.allPic hGCH (hS.small_conditions hCH) hG hu⟩

/-- Three compactness principles with Borel's conjecture, a Q-set and large splitting. -/
theorem exists_qSet_borel_points :
    ∃ N : CTM.{u}, (withQSet false true true false true true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧
      ThinSetPrincipleIn N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
      SeqCompactPointsFullIn N.carrier := by
  obtain ⟨N, h, hc, hl, -, hp⟩ := exists_qSet_borel_points_steps.{u}
  exact ⟨N, h, hc, hl, hp⟩

assert_standard_axioms exists_qSet_borel_tree_steps
assert_standard_axioms exists_qSet_borel_points_steps

end TopologyByExample.Forcing.FarQSetRows
