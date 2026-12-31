/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.HittingIn
public import TopologyByExample.Forcing.CreatureModel.Instance
public import TopologyByExample.Forcing.GradedFull.SmallSpec
public import TopologyByExample.Forcing.Laver.Iteration
public import TopologyByExample.Forcing.Mathias.Spec
public import TopologyByExample.Forcing.MeasuredQSet.Params
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UnseparatedSteps.Internal
import TopologyByExample.Forcing.AutomorphismModels.Silver.LaverEscape
import TopologyByExample.Forcing.AutomorphismModels.Silver.MathiasEscape
import TopologyByExample.Forcing.BoundedQSet.Fillers
import TopologyByExample.Forcing.CompactPoints.Schedule
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.SplittingNoPartition
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.Laver.Souslin
import TopologyByExample.Forcing.Mathias.Souslin
import TopologyByExample.Forcing.MeasuredModel.Slots.Escape
import TopologyByExample.Forcing.MeasuredModel.Slots.Points.Result
import TopologyByExample.Forcing.MeasuredModel.Slots.Result
import TopologyByExample.Forcing.PointKept.Keeps
import TopologyByExample.Forcing.PointKept.LaverSteps
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.SouslinFree.Countable.PairRows
import TopologyByExample.Forcing.UnseparatedSteps.Iterate

/-!
# Borel's conjecture and an uncountable Q-set with a prescribed preservation property

Use Laver forcing cofinally between measured splitting tasks. For a large
splitting number also use Mathias forcing, and for Souslin's hypothesis
use the small forcing which destroys Souslin trees. A common property of
these iterands can be used to preserve a ground system along the iteration.
The property can refer to the ground model, for instance to compare its
first uncountable ordinal with that at the current stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel ProperIteration ProperPreservation BoundedQSet PartitionForcing.Different
open CreatureModel MeasuredModel CompactPoints FarQSetRows StageReflect RandomPoint
open TrivialInPowerRows UniverseProfile PartitionForcing.SmallTrees

/-- The splitting number can be small or large, with or without Souslin trees.
Any property obtained by iterating the stated preservation hypotheses holds
in the same model as the indicated profile. -/
theorem exists_qSet_borel_of_supplies (small sh : Bool)
    {Φ : CTM.{u} → ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} {P : CTM.{u} → Prop}
    (hl : ∀ M, Supplies (laverIterSpec M) (Φ M))
    (hm : small = false → ∀ M, Supplies (mathiasIterSpec M) (Φ M))
    (ht : sh = true → ∀ M, Supplies (smallTreeSpec M) (Φ M))
    (hs : ∀ {M : CTM.{u}} {D : CreatureQSet.Params M.carrier} {b : ZFSet.{u}} (hb : b ∈ M.carrier),
      D.sys.Thins → Supplies ((fullDescribed D).spec hb) (Φ M))
    (hext : ∀ {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}},
      DiamondIn M.carrier → CSIterAllProper M S → Supplies S (Φ M) →
        ∀ hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G, P (M.extend _ hG)) :
    ∃ N : CTM.{u}, (withQSet small true true false true true false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnseparatedStepsIn N.carrier ∧
      ¬ SmallHittingSubfamiliesIn N.carrier ∧ P N := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨ι, r, Y, hY⟩ := Slots.exists_ground hM.ch
  obtain ⟨D, F, hD, hF, hx, hw, -⟩ := hY.toIsBase.exists_measured (M := M)
  obtain ⟨b, hb, hB⟩ := exists_isPointBook (M := M) (hM.gch rfl)
  have hBk := hB.isClearBook.isBookkeeping
  let R := cond small (laverIterSpec M) (mathiasIterSpec M)
  let X := cond sh (smallTreeSpec M) (laverIterSpec M)
  let T := mix R (mix (laverIterSpec M) X (available_mem hb)) (availableTagged_mem hb)
  let S := F.withSplitting hb T
  have other {Ψ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies (laverIterSpec M) Ψ)
      (hm : small = false → Supplies (mathiasIterSpec M) Ψ)
      (ht : sh = true → Supplies (smallTreeSpec M) Ψ) : Supplies T Ψ := by
    refine supplies_mix _ ?_ (supplies_mix _ h ?_)
    · cases small
      · exact hm rfl
      exact h
    cases sh
    · exact h
    exact ht rfl
  have cofinal {Ψ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (h : Supplies R Ψ ∨ Supplies (laverIterSpec M) Ψ ∨ Supplies X Ψ) : Cofinally S Ψ :=
    hB.cofinally_three hb (tasks_mem hb) (fun β _ ↦ SameStage.refl X β)
      hB.isClearBook.notMem_tasks h
  have hAll : AllPic S := allPic_mix _ (F.supplies_isPicIn hb) <| other
    (supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver)
    (fun _ ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
    (fun _ ↦ (isBackdrop_smallTree M).pic)
  have hLsm : Iterand.HasSmallNames (laverIterSpec M) :=
    fun _ _ hcc hs _ hτ ↦ Iterand.small_niceName hcc hs hτ
  have hTsm : Iterand.HasSmallNames T := by
    refine .mix _ ?_ (.mix _ hLsm ?_)
    · cases small
      · exact fun _ _ hcc hs _ hτ ↦ Iterand.small_niceName hcc hs hτ
      exact hLsm
    cases sh
    · exact hLsm
    exact smallTree_small M
  have hSm : (full S).P ⊆ PartitionForcing.Small M.carrier :=
    Iterand.small_conditions_of_stage _ (hAll.aleph2CC hM.ch)
      (.mix _ (fun _ _ hcc hs ↦ F.E.names_small hcc hs F.small F.size) hTsm) _ _
  obtain ⟨G, hG, -⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have hsplit : Supplies (F.E.spec hb) (Φ M) := hF ▸ hs hb hD.thins
  have hP := hext hM.diamond hAll.proper
    (supplies_mix _ hsplit (other (hl M) (fun h ↦ hm h M) (fun h ↦ ht h M))) hG
  have he := supplies_mix (tasks_mem hb) (hY.supplies_escape hb hD hF) <| other
    (supplies_laver.mono fun _ _ h ↦ h ▸ LaverHitting.laverPoset_keepsEscape)
    (fun _ ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ mathiasPoset_keepsEscape)
    (fun _ ↦ (supplies_smallTree_totallyProper M).mono fun _ _ h ↦ h.rowPreserving.keepsEscape)
  have hu := unseparatedStepsIn_of_keepsEscape hAll hM.ch he hG
  have htree : sh ↔ ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier := by
    cases sh
    · have hpres : Supplies T PreservesSouslin := other
        (supplies_laver.mono fun N _ h ↦ h ▸ LaverAlternation.preservesSouslin_laver N)
        (fun _ ↦ supplies_mathias.mono fun N _ h ↦ h ▸ PartitionForcing.preservesSouslin_mathias N)
        (fun h ↦ nomatch h)
      exact iff_of_false Bool.false_ne_true (not_not_intro (existsSouslinTree_of_stages hM hAll
        (supplies_mix _ (F.supplies_preservesSouslin hb) hpres).stage hG))
    exact iff_of_true rfl (not_existsBinarySouslinTreeIn_of_smallTree hAll hM.ch
      (fun _ h ↦ cofinal (.inr (.inr h))) hG)
  have hL : LaverStages S := by
    intro α hα
    obtain ⟨β, hβ, hαβ, h⟩ := cofinal (.inr (.inl supplies_laver)) α hα
    exact ⟨β, hβ, hαβ, h hβ⟩
  cases small
  · have ht : Supplies T StageSteps := other supplies_laver_stageSteps
      (fun _ ↦ supplies_mathias.mono fun _ _ h ↦ h ▸
        stageSteps_of_hasLaverProperty hasLaverProperty_mathias isPicIn_mathias.proper)
      (fun _ ↦ (supplies_smallTree_totallyProper M).mono fun _ _ ↦ stageSteps_of_totallyProper)
    have hbo := borelIn_of_point_stages (stages_withSplitting F hb ht) hAll hL hM.ch
      (PointKept.keepsPoints hD) hF hG
    have hbd := hAll.not_bounding hM.ch hG (cofinal (.inr (.inl supplies_laver_addsDominating)))
    have hns := hAll.not_splitting hM.ch hG (cofinal (.inl supplies_mathias_addsUnsplit))
    obtain ⟨hQ, hcov, hc, hn⟩ := last_model_of_point_steps hAll hSm
      (ht.mono fun _ _ h ↦ h _) (hM.gch rfl) hBk hY hD hF hx hw hG
      (fun h ↦ hbd (chIn_implies_boundingNumberEqAleph1In h))
    exact ⟨_, (InvariantValues.of_mathias hns hbd hbo).holds_withQSet hc hQ
      (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov) htree, hc, hu, hn, hP⟩
  have hT : Supplies T fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier, SlottedIterand F N hN Q := other
    (supplies_laver.mono fun _ _ h _ ↦ .inl (.laver h)) (fun h ↦ nomatch h)
    (fun _ ↦ (supplies_smallTree_totallyProper M).mono fun _ _ h _ ↦ .inr (.inr (.inr (.inl h))))
  have hS : SlottedStages F S :=
    (supplies_mix (tasks_mem hb) (F.E.supplies_spec hb fun _ _ _ _ hd hg _ ↦
      .inl (.split hd hg rfl)) hT).stage
  obtain ⟨h, hc, hn⟩ := hS.holds (bc := true) hAll hSm (fun _ ↦ hL) (fun h ↦ nomatch h)
    (fun h ↦ nomatch h) (hM.gch rfl) hBk hY hD hF hx hw hG htree
  exact ⟨_, h, hc, hu, hn, hP⟩

end TopologyByExample.Forcing.SubOstaszewski.Weighted
