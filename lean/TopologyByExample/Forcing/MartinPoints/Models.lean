/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinPoints.Martin
public import TopologyByExample.Forcing.ThinSets.Schedule
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CompactPoints.Books
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.ProperIteration.Continuum

/-!
# Compactness principles with Martin's axiom

On free stages schedule every small ccc order, using the task book
for the compact point principles. The other stages still provide the
thin set principle, free sequences and omitted points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MartinPoints

open TransitiveModel ProperIteration BoundedQSet StageReflect CompactPoints FarQSetRows


/-- A single model of Martin's axiom with continuum ℵ₂ and the three point principles. -/
theorem exists_martin_points : ∃ N : CTM.{u},
    UniverseProfile.martinAxiom.Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ThinSetPrincipleIn N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨B⟩, hb, hB⟩ := exists_pointGround.{u}
  have hCH := gchIn_implies_chIn hGCH
  let S := mix (schedule hb) (ThinSets.schedule B) (tasks_mem hb)
  have hAll : AllPic S :=
    (supplies_mix (tasks_mem hb) (supplies_pic hb) ThinSets.filler_schedule.pic).stage
  have hSm : Iterand.HasSmallNames S :=
    .mix _ (small_names hb) ThinSets.filler_schedule.small
  have hPs := Iterand.small_conditions_of_stage S (hAll.aleph2CC hCH) hSm _
    (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, -⟩ := exists_generic M (StageReflect.full S) (ForcingPoset.one_mem_P _)
  have hma := martin hb hB.isClearBook.isBookkeeping hAll hCH hPs
    (fun _ h ↦ SameStage.mix_left _ h) hG
  have h2 : ContinuumEqAleph2In (finalModel hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      (fun h ↦ chIn_implies_not_martinAxiomAleph1In h hma), hAll.continuum_le hCH hG⟩
  exact ⟨_, UniverseProfile.holds_martinAxiom hma, h2,
    ThinSets.points hAll hGCH hPs hG fun _ hf ↦
      SameStage.mix_right _ fun h ↦ hf (hB.isFree_of_mem_tasks h)⟩

assert_standard_axioms exists_martin_points

end TopologyByExample.Forcing.MartinPoints
