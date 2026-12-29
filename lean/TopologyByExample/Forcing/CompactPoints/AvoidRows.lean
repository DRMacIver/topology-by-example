/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.StrongPPointInternal
public import TopologyByExample.Forcing.Principles.SmallHitting
public import TopologyByExample.Forcing.ThinSets.Schedule
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UnseparatedSteps.Internal
import TopologyByExample.Forcing.AutomorphismModels.Silver.MathiasEscape
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.BranchingTower.KeptTowers
import TopologyByExample.Forcing.BranchingTower.SlightIteration
import TopologyByExample.Forcing.ConvergenceModels.OmegaHitting
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.HittingRows.QSetModels
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.JointProfiles.NoTreeStrongPPoint
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SouslinFree.Countable.PairRows
import TopologyByExample.Forcing.UnseparatedSteps.CopyTests

/-!
# Thin sets and uncountable Q-sets with large covering number

In addition to the reserved stages and the avoiding posets, use Hechler forcing
for large bounds and covering number, and the tree posets for Souslin's hypothesis.
To make the splitting number large too, insert Mathias forcing. Both choices keep
towers and preserve the rows used for coding pairs.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect BoundedQSet
open ProperPreservation FarRelationRows FarQSetRows AvoidCoding BranchingTower
open RowHitting (RowPreservingFor)
open PartitionForcing.SmallTrees

private theorem exists_avoid (s : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withQSet s true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ThinSetPrincipleIn N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
      UnseparatedStepsIn N.carrier ∧ NoStrongPPointIn N.carrier ∧
      (s = true → SmallHittingIn N.carrier) := by
  obtain ⟨M, b, hGCH, ⟨F⟩, hb, hbk⟩ := exists_pointGround.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hBk := hbk.isClearBook.isBookkeeping
  obtain ⟨x, i, B, hx⟩ := Avoid.exists_codes (N := M.carrier)
  obtain ⟨p, hpM, hp⟩ := exists_isCoding M.carrier
  have hB := hx.B_mem
  let H := hechlerSpec M aleph2In_mem isOrdinal_aleph2In
  let L := if s then H else mathiasIterSpec M
  let T := mix H (mix L (ThinSets.schedule F) (available_mem hb)) (availableTagged_mem hb)
  let S := withAvoid hB hb T
  have hH : IsTame H := isTame_hechler M
  have hL : IsSlight L := by
    unfold L
    split
    · exact hH.isSlight
    · exact isSlight_mathias M
  have hf := ThinSets.filler_schedule (B := F)
  have hT : IsSlight T :=
    isSlight_mix _ hH.isSlight (isSlight_mix _ hL ⟨hf.pic, hf.small⟩)
  have hAll := hT.allPic hB hb
  have hcof {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (h : Supplies H Φ ∨ Supplies L Φ ∨ Supplies (smallTreeSpec M) Φ) : Cofinally S Φ :=
    hbk.cofinally_three hb (tasks_mem hb) (fun _ hf ↦ sameStage_tree_of_free hf)
      hbk.isClearBook.notMem_tasks h
  have hu : ∀ β, ¬ IsFree M β → SameStage S (ThinSets.schedule F) β :=
    fun _ hn ↦ (SameStage.mix_right _ fun h ↦ hn (hbk.isFree_of_mem_tasks h)).trans
      ((SameStage.mix_right _ fun h ↦ hn (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp h).1).2).trans
        (.mix_right _ fun h ↦ hn (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp h).1).2))
  have both {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (hh : Supplies H Φ) (hm : Supplies (mathiasIterSpec M) Φ) : Supplies L Φ := by
    unfold L
    split <;> assumption
  have stages {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (ha : Supplies (avoidSpec hB hb) Φ) (hh : Supplies H Φ) (hl : Supplies L Φ)
      (ht : ∀ N Q, RowHitting.TotallyProper N.carrier Q → Φ N Q) : Supplies S Φ :=
    supplies_mix _ ha (supplies_mix _ hh (supplies_mix _ hl (hf.total.mono ht)))
  have hpair : Supplies H fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p) :=
    (supplies_hechler_hasLinkedColouring aleph2In_mem isOrdinal_aleph2In).mono
      (fun _ _ h ↦ h.rowPreservingFor hp)
  have hm : Supplies (mathiasIterSpec M) fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p) := by
    obtain ⟨c₀, -, c₁, -, hd, he⟩ := hp.exists_digits hpM
    rw [he]
    exact supplies_mathias.mono fun _ _ h ↦ h ▸ TrivialInPowerRows.mathiasPoset_keepsEscape c₀ c₁ hd
  have hrow := stages (Φ := fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p))
    ((supplies_avoid_hasLinkedColouring hB hb).mono fun _ _ h ↦ h.rowPreservingFor hp)
    hpair (both hpair hm) (fun _ _ h ↦ h.rowPreserving _)
  have htail := supplies_avoid_rowPreservingFor hB hb
  have hkeep : Supplies H KeepsTowers :=
    hH.rows.mono fun _ _ h ↦ keepsTowers_of_rowPreservingFor h
  have htow := stages (Φ := KeepsTowers)
    (htail.mono fun _ _ h ↦ keepsTowers_of_rowPreservingFor h)
    hkeep (both hkeep supplies_mathias_keepsTowers) (fun _ _ h ↦ h.keepsTowers)
  obtain ⟨G, hG, -⟩ := exists_generic M (StageReflect.full S) (ForcingPoset.one_mem_P _)
  have hQ := hT.existsQSetIn hB hb hx hCH hBk.1 hBk.2 hG
  have hc : ContinuumEqAleph2In (finalModel hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      (powerAleph1EqContinuumIn_implies_not_chIn hQ.powerAleph1EqContinuumIn),
      hAll.continuum_le hCH hG⟩
  have htree := not_existsBinarySouslinTreeIn_of_smallTree hAll hCH
    (fun _ h ↦ hcof (.inr (.inr h))) hG
  have hbd := hAll.not_bounding hCH hG (hcof (.inl (supplies_hechler_addsDominating M _ _)))
  have hcov := hAll.not_meagreCovering hCH hG (hcof (.inl (supplies_hechler_addsCohen M _ _)))
  obtain ⟨hv, hsh⟩ : InvariantValues (finalModel hG).carrier s true true true true false false ∧
      (s = true → SmallHittingIn (finalModel hG).carrier) := by
    cases s
    · have hs := hAll.not_splitting hCH hG (hcof (.inr (.inl supplies_mathias_addsUnsplit)))
      exact ⟨.of_allLarge hs hbd hcov, fun e ↦ (Bool.false_ne_true e).elim⟩
    · have hr := stages htail hH.rows hH.rows (fun _ _ h ↦ h.rowPreserving _)
      have hs := csIter_splittingNumberEqAleph1In hCH hAll.proper
        isLimitOrdinal_aleph2In.2.2 hr.stage (ZFSet.mem_insert _ _) hG
      exact ⟨.of_hechler hs hbd hcov, fun _ ↦ hAll.smallHittingIn hCH hr.stage hG⟩
  obtain ⟨hti, hfp, hsq⟩ := ThinSets.points hAll hGCH (hT.small_withAvoid hB hb hCH) hG hu
  exact ⟨_, hv.holds_withQSet hc hQ (towerNumberEqAleph1In_of_keepsTowers hAll hCH htow.stage hG)
    (iff_of_true rfl htree), hc, hti, hfp, hsq,
    unseparatedStepsIn_finalModel hAll hCH hpM hp hrow.stage hG,
    noStrongPPointIn_of_freeIn hG hAll hCH (fun _ hα _ hT h hf ↦
      freeIn_csIter hAll.proper htow.stage hG hα hT h hf), hsh⟩

public section

/-- Three compactness principles, an uncountable Q-set and small splitting. -/
theorem exists_hechler_qSet_points : ∃ N : CTM.{u},
    (UniverseProfile.withQSet true true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ThinSetPrincipleIn N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
      UnseparatedStepsIn N.carrier ∧ NoStrongPPointIn N.carrier ∧ SmallHittingIn N.carrier :=
  let ⟨N, h, hc, ht, hf, hs, hu, hp, hh⟩ := exists_avoid.{u} true
  ⟨N, h, hc, ht, hf, hs, hu, hp, hh rfl⟩

/-- Three compactness principles, an uncountable Q-set and large splitting. -/
theorem exists_mathias_qSet_points : ∃ N : CTM.{u},
    (UniverseProfile.withQSet false true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ThinSetPrincipleIn N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
      UnseparatedStepsIn N.carrier ∧ NoStrongPPointIn N.carrier :=
  let ⟨N, h, hc, ht, hf, hs, hu, hp, _⟩ := exists_avoid.{u} false
  ⟨N, h, hc, ht, hf, hs, hu, hp⟩

end

end TopologyByExample.Forcing.CompactPoints
