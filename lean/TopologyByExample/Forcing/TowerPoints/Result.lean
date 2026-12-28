/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Schedule
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UnseparatedSteps.Internal
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.TowerPoints.Preserved
import TopologyByExample.Forcing.TowerPoints.Reflect
import TopologyByExample.Forcing.UnseparatedSteps.Iterate

/-!
# Compactness principles with large tower number

Use the finite promise poset for each task given by bookkeeping. At
the other free stages add Cohen reals and specialise trees. The reserved
stages for thin sets, free sequences and omitted points are totally
proper. All stages preserve tests for finite rows, giving both failure
of Martin's axiom and the principle of unseparated steps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration BoundedQSet StageReflect FarQSetRows
open PartitionForcing.SmallTrees RowHitting

/-- A large tower number with Souslin's hypothesis, failure of Martin's axiom,
and four principles for compactness. -/
theorem exists_largeTowerNumber_points : ∃ N : CTM.{u},
    (UniverseProfile.largeTowerNumber true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ThinSetPrincipleIn N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
      UnseparatedStepsIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨F⟩, hb, hbk⟩ := exists_pointGround.{u}
  have hCH := gchIn_implies_chIn hGCH
  let C := cohenSpec M aleph2In_mem isOrdinal_aleph2In
  let S := mix (TowerPoints.schedule hb) (mix C (ThinSets.schedule F) (available_mem hb))
    (tasks_mem hb)
  have hf := ThinSets.filler_schedule (B := F)
  have hp : Supplies S fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_mix _ (TowerPoints.supplies_pic hb)
      (supplies_mix _ (supplies_cohen_isPicIn M _ _) hf.pic)
  have hAll : AllPic S := hp.stage
  have hsm : Iterand.HasSmallNames S :=
    .mix _ (TowerPoints.small_names hb) (.mix _ (cohenBounded M).spec_small hf.small)
  have hPs := Iterand.small_conditions_of_stage S (hAll.aleph2CC hCH) hsm _ (ZFSet.mem_insert _ _)
  have hu : ∀ β, ¬ IsFree M β → SameStage S (ThinSets.schedule F) β :=
    fun _ hn ↦ (SameStage.mix_right _ fun h ↦ hn (hbk.isFree_of_mem_tasks h)).trans
      (.mix_right _ fun h ↦ hn (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp h).1).2)
  have hcof {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (h : Supplies C Φ ∨ Supplies (smallTreeSpec M) Φ) : Cofinally S Φ :=
    hbk.cofinally_mixed hb (tasks_mem hb) (fun _ hf ↦ sameStage_tree_of_free hf)
      hbk.isClearBook.notMem_tasks h
  have hrow {e : ZFSet.{u}} (he : FiniteRows e) :
      Supplies S fun N Q ↦ RowPreservingFor N.carrier Q e :=
    supplies_mix _ ((TowerPoints.supplies_centred hb).mono fun _ _ h ↦ h.rowPreservingFor he)
      (supplies_mix _ ((supplies_cohen_rowPreserving M _ _).mono fun _ _ h ↦ h e)
        (hf.total.mono fun _ _ h ↦ h.rowPreserving e))
  obtain ⟨G, hG, -⟩ := exists_generic M (StageReflect.full S) (ForcingPoset.one_mem_P _)
  have ht := TowerPoints.not_tower_final hb hbk.isClearBook.isBookkeeping hAll hCH hPs
    (fun _ h ↦ SameStage.mix_left _ h) hG
  obtain ⟨e, he, hr⟩ := TowerPoints.exists_rows M.carrier
  have hma := hr.not_martin_final he hAll hCH (hrow hr.finite) hG
  have hcov := hAll.not_meagreCovering hCH hG (hcof (.inl (supplies_cohen_addsCohen M _ _)))
  have htree := not_existsBinarySouslinTreeIn_of_smallTree hAll hCH (fun _ h ↦ hcof (.inr h)) hG
  have hc : ContinuumEqAleph2In (finalModel hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      (mt chIn_implies_towerNumberEqAleph1In ht), hAll.continuum_le hCH hG⟩
  obtain ⟨hti, hfp, hsq⟩ := ThinSets.points hAll hGCH hPs hG hu
  obtain ⟨p, hpM, hp⟩ := exists_isCoding M.carrier
  exact ⟨_, UniverseProfile.holds_largeTowerNumber ht hcov hma true (iff_of_true rfl htree),
    hc, hti, hfp, hsq, unseparatedStepsIn_finalModel hAll hCH hpM hp (hrow hp.finiteRows).stage hG⟩

assert_standard_axioms exists_largeTowerNumber_points

end TopologyByExample.Forcing.CompactPoints
