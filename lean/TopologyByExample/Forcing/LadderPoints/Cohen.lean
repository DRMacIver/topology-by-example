/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderPoints.Interleave
public import TopologyByExample.Forcing.Principles.TrivialAutomorphisms
import TopologyByExample.Forcing.AutomorphismModels.Reaching.SilverCohen
import TopologyByExample.Forcing.CompactPoints.Disjoint
import TopologyByExample.Forcing.ConvergenceModels.MoreIterationModels
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.LadderRows.Ground

/-!
# Trivial automorphisms with ladder uniformisation and compact points

Use Silver forcing and Cohen forcing at the limits in two disjoint reaching sets.
A third reaching set carries the guesses for compact points and free sequences.
Point families reflect to stages in this third set and are freed two stages later.
The ladder forcing can still occur at arbitrarily late stages. As all iterands
preserve indexed rows, we obtain both small tests for filters and the preservation
of escaping pairs needed for trivial automorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect Silver TrivialGluing MillerReflect
open FarQSetRows FarRelationRows LadderPoset
open BoundedQSet (tasks_mem)
open PartitionForcing.SmallTrees

/-- The Cohen profile with Souslin's hypothesis, trivial automorphisms, splitting columns,
ladder uniformisation and the three point principles. -/
theorem exists_cohen_ladder_points :
    ∃ N : CTM.{u},
      (UniverseProfile.withoutTree false true false true true false false false).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier ∧
          SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
            SplittingColumns.SplittingColumnsIn N.carrier ∧ LadderUniformisationIn N.carrier ∧
              AutomorphismsInducedIn N.carrier := by
  obtain ⟨M, hM, -, U, disj, hu, B, hg⟩ := exists_disjoint_book.{u} 2
  have hGCH := hM.gch rfl
  obtain ⟨E, L, l, T, S, hc, hl, he, ht, hs, hd⟩ := LadderPoset.exists_ground hM.diamond
  obtain ⟨b, hb, hB⟩ := exists_isPointBook (M := M) hGCH
  let C := cohenSpec M aleph2In_mem isOrdinal_aleph2In
  let A := mix (silverSpec M) C (hu 0).1
  let D := besideReserved A (reserved B (freeThirds M)) (hu 2).1 true
  let R := mix C D (available_mem hb)
  let I := mix S.smallSpec R (tasks_mem hb)
  have hF := isFiller_reserved (B := B) isFiller_freeThirds
  have hC := supplies_cohen_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hp : Supplies R (fun N Q ↦ IsPicIn N.carrier Q) :=
    supplies_mix _ hC (supplies_mix _ (supplies_mix _ supplies_silver_isPicIn hC) hF.pic)
  have ha : CHStages I := chStages_ladderMix (hb := hb) hM.ch hp ht hs hd
  have hR : SmallNames R := smallNames_cohen.mix
    (((SmallNames.of_forall silverSpec_small).mix smallNames_cohen _).mix (.of_forall hF.small) _) _
  have hSm := small_ladderMix (hb := hb) hR ha
  have hrow := SplittingColumns.supplies_cohen_rowPreserving
    (M := M) aleph2In_mem isOrdinal_aleph2In
  have hr : Supplies I (fun N Q ↦ IndexedRows.RowPreserving N.carrier Q) :=
    supplies_mix _ (S.smallSpec_total.mono fun _ _ ↦ IndexedRows.rowPreserving_of_totallyProper)
      (supplies_mix _ hrow (supplies_mix _ (supplies_mix _ supplies_silver_indexedRows hrow)
        (hF.total.mono fun _ _ ↦ IndexedRows.rowPreserving_of_totallyProper)))
  have hD (β) (hf : IsFree M β) : SameStage D (smallTreeSpec M) β :=
    (besideReserved_free (hu 2).1 rfl β hf).trans (sameStage_tree_of_free hf)
  obtain ⟨hlim, hres⟩ := besideReserved_stages (S := I) (A := A) (sh := true)
    (R := reserved B (freeThirds M)) (hu 2).1 (sameStage_of_not_isFree hb hB)
  obtain ⟨G, hG, -⟩ := exists_generic M (full I) (full I).one_mem_P
  have hn := csIter_meagreUniformityEqAleph1In hM.ch isLimitOrdinal_aleph2In.2.2
    (fun γ hγ K hK ↦ RowHitting.RowPreserving.of_indexed (hr.stage γ hγ K hK))
    (ZFSet.mem_insert _ _) hG
  have hcov := ha.not_meagreCovering hG (hB.cofinally_mixed hb (tasks_mem hb) hD
    hB.isClearBook.notMem_tasks (.inl (supplies_cohen_addsCohen M _ _)))
  have h2 := ha.continuumEqAleph2In hG (hB.cofinally_mixed hb (tasks_mem hb) hD
    hB.isClearBook.notMem_tasks (.inl (supplies_cohen_addsReal M _ _)))
  have hT := ha.not_existsBinarySouslinTreeIn_of_smallTree (fun _ h ↦
    hB.cofinally_mixed hb (tasks_mem hb) hD hB.isClearBook.notMem_tasks (.inr h)) hG
  have hQ := not_existsQSetIn_of_chStages ha (empty_mem _)
    (hr.mono fun _ _ h ↦ h.chains).stage hG
  have hP := power_of_small ha hGCH hSm hG h2
  obtain ⟨hfp, hsq⟩ := (usesPoints_of_reserved_on isFiller_freeThirds hg
    (hres rfl)).last_of_chStages ha hGCH hSm hG
  refine ⟨_, (InvariantValues.of_small_uniformity hn hcov).holds_withoutTree
    (continuumEqAleph2In_implies_not_chIn h2)
    (iff_of_false Bool.false_ne_true (not_not_intro hP)) hT hQ, h2,
    pointFamiliesFreeIn_of_reserved_on ha hSm hG
      ((hu 2).2.1.extend_of_chStages ha hG) (hres rfl), hfp, hsq,
    (SplittingColumns.splittingColumnsIn_iff h2).mpr
      ⟨hP, SplittingColumns.smallTestsIn_of_chStages ha hr.stage hG⟩,
    ladderUniformisationIn_last ha (cofinally_uniformises_mix (hb := hb) hB hGCH ha hSm)
      S.index_mem hl he hc hG, automorphismsInducedIn_of_silver_of_chStages ha
      (fun γ hγ K hK ↦ (RowHitting.RowPreserving.of_indexed (hr.stage γ hγ K hK)).keepsEscape)
      hG (hu 0).2.1 (hu 1).2.1 ?_ ?_⟩
  · intro ξ hξ hx hcb
    have h := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hξ)
      (ground_subset hG (trans aleph2In_mem hξ)) hcb
    exact ((hlim ξ hξ h (disj 0 2 (by decide) ξ hx)).trans
      (.mix_left _ hx)).stage supplies_silver hξ _
  · intro ξ hξ hx hcb
    have h := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hξ)
      (ground_subset hG (trans aleph2In_mem hξ)) hcb
    exact ((hlim ξ hξ h (disj 1 2 (by decide) ξ hx)).trans
      (.mix_right _ (disj 1 0 (by decide) ξ hx))).stage (supplies_cohen_catching M _ _) hξ _

assert_standard_axioms exists_cohen_ladder_points

end TopologyByExample.Forcing.CompactPoints
