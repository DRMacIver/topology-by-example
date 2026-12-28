/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Realised
public import TopologyByExample.Forcing.CompactPoints.Schedule
public import TopologyByExample.Forcing.GradedFull.SmallSpec
public import TopologyByExample.Forcing.JointProfiles.QSetLocalization
public import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FiniteNorm.Instance
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.ProperModels.TreeReals

/-!
# Free sequences and sequentially compact families with an uncountable Q-set

At stages available for a further iterand use Miller forcing or an iterand
adding unsplit reals. The other free stages are used for splitting posets
and the small poset which destroys Souslin trees. In each case the final
model has an uncountable `Q`-set, no Souslin trees, `𝔟 = cov(ℳ) = ℵ₁` and
`𝔡 = non(ℳ) = 𝔠 = ℵ₂`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation CompactPoints StageReflect
open FarRelationRows hiding withTree
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {b : ZFSet.{u}}

/-- The small poset which destroys Souslin trees is a filler. -/
theorem isFiller_smallTree : IsFiller (smallTreeSpec M) :=
  ⟨(isBackdrop_smallTree M).pic, supplies_smallTree_totallyProper M, smallTree_small M⟩

/-- The ground model, the guesses and the bookkeeping. -/
theorem exists_ground : ∃ (M : CTM.{u}) (b : ZFSet.{u}), GCHIn M.carrier ∧
    Nonempty (FarRelationRows.Book M) ∧ b ∈ M.carrier ∧ IsClearBook M b :=
  let ⟨M, b, h, hB, hb, hC⟩ := exists_pointGround.{u}
  ⟨M, b, h, hB, hb, hC.isClearBook⟩

variable {B : FarRelationRows.Book M} (hb : b ∈ M.carrier)
  {C R : CSIterSpec M (aleph2In M.carrier)}

/-- Properties of the extra iterand occur cofinally often between the tasks. -/
theorem cofinally_scheduled (hB : IsPointBook M b)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hR : Supplies R Φ) :
    Cofinally (mix C (scheduled B hb R (smallTreeSpec M)) (tasks_mem hb)) Φ :=
  hB.cofinally hb B (tasks_mem hb) hB.isClearBook.notMem_tasks (.inl hR)

/-- Whatever the tasks and the extra iterand, the five reserved stages give free sequences
and compact points, while cofinally many remaining stages destroy all Souslin trees. -/
theorem points_of_tasks (hB : IsPointBook M b) (hGCH : GCHIn M.carrier)
    (hAll : AllPic (mix C (scheduled B hb R (smallTreeSpec M)) (tasks_mem hb)))
    (hSm : (full (mix C (scheduled B hb R (smallTreeSpec M)) (tasks_mem hb))).P ⊆ Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric
      (full (mix C (scheduled B hb R (smallTreeSpec M)) (tasks_mem hb))) G) :
    ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier ∧
      SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
      SeqCompactPointsFullIn (finalModel hG).carrier :=
  ⟨not_existsBinarySouslinTreeIn_of_smallTree hAll (gchIn_implies_chIn hGCH)
    (fun _ h ↦ hB.cofinally hb B (tasks_mem hb) hB.isClearBook.notMem_tasks (.inr h)) hG,
    (usesPoints_scheduled B hb (tasks_mem hb) (fun _ ↦ hB.isFree_of_mem_tasks)
      isFiller_smallTree).last hAll hGCH hSm hG⟩

/-- **Splitting posets with compact points.** The argument says whether `𝔰 = ℵ₁`. -/
theorem exists_qSet_creature_points (s : Bool) :
    ∃ N : CTM.{u}, (withQSet s false true false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨B⟩, hb, hB⟩ := exists_pointGround.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hBk := hB.isClearBook.isBookkeeping
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨E, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  let T (R : CSIterSpec M (aleph2In M.carrier)) := scheduled B hb R (smallTreeSpec M)
  have hf := isFiller_reserved (B := B) isFiller_smallTree
  obtain ⟨R, hT, hlast⟩ : ∃ R, E.IsLocalizing (T R) ∧
      ∀ G (hG : IsGeneric (full (E.withSplitting hb (T R))) G),
        ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier →
        ContinuumEqAleph2In (finalModel hG).carrier ∧
        (withQSet s false true false true false false true).Holds (finalModel hG).carrier := by
    cases s
    · obtain ⟨U⟩ : Nonempty (FiniteNorm.UnsplitIteration M E.𝒲 E.𝓑) :=
        h𝒲 ▸ h𝓑 ▸ FiniteNorm.nonempty_unsplitIteration M
      have ht := isCompanion_mix (available_mem hb) (FiniteNorm.isCompanion_unsplit U)
        (hf.isCompanion E)
      exact ⟨U.T, ht.toIsLocalizing, fun _ hG h ↦ ht.holds hb hGCH hBk hG
        (cofinally_scheduled hb hB (U.supplies.mono fun _ _ h ↦ h.unsplit)) (iff_of_true rfl h)⟩
    · have ht := isPartner_mix (available_mem hb) (isPartner_miller E) (hf.isPartner E)
      exact ⟨_, ht.toIsLocalizing, fun _ hG h ↦ ht.holds hb hGCH hBk hG
        (cofinally_scheduled hb hB supplies_miller_addsUnbounded) (iff_of_true rfl h)⟩
  obtain ⟨G, hG, -⟩ := exists_generic M (full (E.withSplitting hb (T R))) (ForcingPoset.one_mem_P _)
  obtain ⟨htree, hp⟩ := points_of_tasks hb hB hGCH (hT.allPic hb) (hT.small_conditions hb hCH) hG
  obtain ⟨hc, h⟩ := hlast G hG htree
  exact ⟨_, h, hc, hT.oneBoundLocalizationIn h𝒲 h𝓑 hCH hb hG, hp⟩

/-- Free sequences with an uncountable `Q`-set and `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`. -/
theorem exists_qSet_splitting_free :
    ∃ N : CTM.{u}, (withQSet true false true false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier :=
  let ⟨N, h, hc, _, hf, _⟩ := exists_qSet_creature_points.{u} true
  ⟨N, h, hc, hf⟩

/-- Free sequences with an uncountable `Q`-set and `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`. -/
theorem exists_qSet_unsplit_free :
    ∃ N : CTM.{u}, (withQSet false false true false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier :=
  let ⟨N, h, hc, _, hf, _⟩ := exists_qSet_creature_points.{u} false
  ⟨N, h, hc, hf⟩

assert_standard_axioms exists_qSet_creature_points

end TopologyByExample.Forcing.FarQSetRows
