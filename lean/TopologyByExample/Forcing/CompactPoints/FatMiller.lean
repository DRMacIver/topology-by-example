/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Interleave
public import TopologyByExample.Forcing.PartitionLocalization.FatMiller
import TopologyByExample.Forcing.ConvergenceModels.IterationModels
import TopologyByExample.Forcing.FreePoints.Frame
import TopologyByExample.Forcing.FreePoints.Iterand
import TopologyByExample.Forcing.HitSystems.SmallTree

/-!
# Free sets of points with small splitting and large uniformity

Interleave Miller forcing with fat trees, destroying all Souslin trees. When the power of
ℵ₁ is large, free point families at the limit stages. With small power, reserve the limit
stages for guesses and free point families two stages later, obtaining free sequences and
the compact points principle as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect UniverseProfile PartitionLocalization
open PartitionTight (primSet primSet_mem)

/-- Free sets of points, localisation below one bound and `ℵ₂ = 𝔠 < 2^ℵ₁`. -/
theorem exists_fat_miller_points_power : ∃ N : CTM.{u},
    (withoutTree true true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧
        PointFamiliesFreeIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  obtain ⟨D⟩ := CreatureQSet.exists_params hM.ch
  obtain ⟨J, hJ⟩ := exists_isFreeing M
  have hb := empty_mem M.carrier
  let S := freeMix J (millerIterSpec M) (fatSpec D hb)
  have hF := isBackdrop_fatSpec D hb
  have hAll : AllPic S := hJ.allPic_freeMix (supplies_miller.mono fun _ _ h ↦
    h ▸ isPicIn_miller) hF.pic
  obtain ⟨G, hG, _⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  obtain ⟨hv, hc, hl⟩ := last_model_fat_miller D hb hM.ch hAll
    (fun _ hf hr ↦ hJ.supplies_freeMix hr hf) (fun _ h ↦ h.cofinally_limitSucc)
    (fun _ h ↦ h.cofinally_nonlimit) hG
  have hS := not_existsBinarySouslinTreeIn_of_smallTree hAll hM.ch
    (fun _ h ↦ h.cofinally_not_limitSucc) hG
  have hp := hAll.not_powerAleph1EqContinuumIn hM.ch hG (hM.large rfl)
  exact ⟨_, holds_withoutTree (hv.cell_withoutTree true hc (iff_of_true rfl hp)) hS
    (fun hQ ↦ hp hQ.powerAleph1EqContinuumIn), hc, hl,
    hJ.pointFamiliesFreeIn_freeMix hM.ch hAll smallNames_miller (.of_forall hF.small) hG⟩

/-- Free sets of points, free sequences, compact points and localisation below one bound
with `ℵ₂ = 𝔠 = 2^ℵ₁`. -/
theorem exists_fat_miller_points : ∃ N : CTM.{u},
    (withoutTree false true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧
        PointFamiliesFreeIn N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
          SeqCompactPointsFullIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨B⟩, hb, hB⟩ := exists_pointGround.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨D⟩ := CreatureQSet.exists_params hCH
  let S := interleave B hb (fatSpec D hb) (millerIterSpec M)
  let d := ZFSet.pair primSet (code D)
  have hF : PreservesChains d (fatSpec D hb) :=
    ⟨supplies_isPicIn D hb, .of_forall (isBackdrop_fatSpec D hb).small,
      supplies_fat_chainPreserving D hb⟩
  have hR : PreservesChains d (millerIterSpec M) :=
    ⟨supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller, smallNames_miller,
      SplittingColumns.supplies_miller_rowPreserving.mono fun _ _ h ↦ h.chains⟩
  have hS : PreservesChains d S := hF.interleave hR
  have hAll : AllPic S := hS.pic.stage
  obtain ⟨G, hG, _⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  obtain ⟨hv, _, hl⟩ := last_model_fat_miller D hb hCH hAll
    (fun _ ↦ supplies_interleave) (fun _ h ↦ hB.cofinally_tasks hb h)
    (fun _ h ↦ hB.cofinally_available hb h) hG
  obtain ⟨hv, hc, hp⟩ := interleave_profile hB hGCH (pair_mem primSet_mem (code_mem D))
    hF hR (supplies_miller.mono fun N _ h ↦ h ▸ addsReal_miller N) hG hv
  exact ⟨_, hv, hc, hl, hp⟩

assert_standard_axioms exists_fat_miller_points_power
assert_standard_axioms exists_fat_miller_points

end TopologyByExample.Forcing.CompactPoints
