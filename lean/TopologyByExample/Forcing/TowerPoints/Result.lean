/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.TrivialAutomorphisms
public import TopologyByExample.Forcing.ThinSets.Schedule
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UnseparatedSteps.Internal
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.AutomorphismModels.Silver.Iterand
import TopologyByExample.Forcing.AutomorphismModels.Silver.Partner
import TopologyByExample.Forcing.AutomorphismModels.Silver.Prepared
import TopologyByExample.Forcing.BoundedQSet.Fillers
import TopologyByExample.Forcing.CompactPoints.Disjoint
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.HittingRows.Models
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.TowerPoints.Preserved
import TopologyByExample.Forcing.TowerPoints.Reflect
import TopologyByExample.Forcing.UnseparatedSteps.FillerRows
import TopologyByExample.Forcing.UnseparatedSteps.Iterate

/-!
# Trivial automorphisms and compactness principles with large tower number

Use finite promise posets to add pseudointersections. On limits in two
disjoint reaching sets insert Silver and Cohen forcing. The tasks preserve
finite rows and escaping pairs, so Martin's axiom fails, unseparated steps
exist and every automorphism of the power set of the integers modulo finite
sets is induced. For Souslin's hypothesis, use the remaining limits and
successor stages for thin sets, free sequences, omitted points and trees.
Otherwise all the iterands preserve a ground Souslin tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration BoundedQSet StageReflect FarQSetRows
open PartitionForcing.SmallTrees RowHitting

open BranchingTower TrivialGluing TrivialInPowerRows Silver

variable {M : CTM.{u}} {sh : Bool}

private theorem partner_cohen : SlotPartner sh (cohenSpec M aleph2In_mem isOrdinal_aleph2In) :=
  ⟨supplies_cohen_isPicIn M _ _, (cohenBounded M).spec_small,
    (supplies_cohen_rowPreserving M _ _).mono fun _ _ h ↦ h.keepsEscape,
    fun _ ↦ supplies_cohen_preservesSouslin M _ _⟩

private theorem partner_tasks {b : ZFSet.{u}} (hb : b ∈ M.carrier) :
    SlotPartner sh (TowerPoints.schedule hb) :=
  ⟨TowerPoints.supplies_pic hb, TowerPoints.small_names hb,
    (TowerPoints.supplies_centred hb).mono fun _ _ h ↦
      (sigmaLinkedIn_of_isSigmaCentredIn h).keepsEscape,
    fun _ ↦ (TowerPoints.supplies_centred hb).mono fun _ _ ↦
      preservesSouslin_of_isSigmaCentredIn⟩

/-- A large tower number and trivial automorphisms with either choice about
Souslin trees. When removing the trees we can also impose the point principles. -/
theorem exists_largeTowerNumber_induced (sh : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.largeTowerNumber sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnseparatedStepsIn N.carrier ∧
      AutomorphismsInducedIn N.carrier ∧
      (sh = true → ThinSetPrincipleIn N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        SeqCompactPointsFullIn N.carrier) := by
  obtain ⟨M, hM, -, U, disj, hu, B, hg⟩ := FarRelationRows.exists_disjoint_book.{u} 2
  obtain ⟨b, hb, hB⟩ := exists_isPointBook (M := M) (hM.gch rfl)
  let C := cohenSpec M aleph2In_mem isOrdinal_aleph2In
  let A := mix (silverSpec M) C (hu 0).1
  let X := ThinSets.besidePoints A B (hu 2).1 sh
  let S := mix (TowerPoints.schedule hb) (mix C X (available_mem hb)) (tasks_mem hb)
  have hA : SlotPartner sh A := .mix _ slotPartner_silver partner_cohen
  have hS : SlotPartner sh S :=
    .mix _ (partner_tasks hb) (.mix _ partner_cohen (hA.beside _ B))
  have hAll : AllPic S := hS.pic.stage
  have hPs := Iterand.small_conditions_of_stage S (hAll.aleph2CC hM.ch) hS.small _
    (ZFSet.mem_insert _ _)
  have hstage : ∀ β, ¬ IsFree M β → SameStage S X β := sameStage_of_not_isFree hb hB
  obtain ⟨hl, hp⟩ := ThinSets.besidePoints_stages (hu 2).1 hg hstage
  obtain ⟨hs, hc⟩ := sameAtLimits_pair (hu 0).1 disj hl
  obtain ⟨G, hG, -⟩ := exists_generic M (StageReflect.full S) (ForcingPoset.one_mem_P _)
  have ht := TowerPoints.not_tower_final hb hB.isClearBook.isBookkeeping hAll hM.ch hPs
    (fun _ h ↦ SameStage.mix_left _ h) hG
  obtain ⟨e, he, hr⟩ := TowerPoints.exists_rows M.carrier
  have hrow : Supplies S fun N Q ↦ RowPreservingFor N.carrier Q e := by
    have hc := supplies_cohen_rowPreserving M aleph2In_mem isOrdinal_aleph2In
    have ha : Supplies A fun N Q ↦ RowPreserving N.carrier Q :=
      supplies_mix _ supplies_silver_rowPreserving hc
    refine supplies_mix _ ((TowerPoints.supplies_centred hb).mono fun _ _ h ↦
      h.rowPreservingFor hr.finite) (supplies_mix _ (hc.mono fun _ _ h ↦ h e) ?_)
    suffices hx : Supplies X fun N Q ↦ RowPreserving N.carrier Q from hx.mono fun _ _ h ↦ h e
    cases sh
    · exact supplies_mix _ ha ha
    exact supplies_mix _ ha (ThinSets.filler_schedule.total.mono fun _ _ h ↦ h.rowPreserving)
  have hma := hr.not_martin_final he hAll hM.ch hrow hG
  have hcov := hAll.not_meagreCovering hM.ch hG
    (hc.cofinally (hu 1).2.1 (supplies_cohen_addsCohen M _ _))
  have htree : sh ↔ ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier := by
    cases sh
    · exact iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_of_stages hM hAll (hS.souslin rfl).stage hG))
    · exact iff_of_true rfl (not_existsBinarySouslinTreeIn_of_smallTree hAll hM.ch
        (fun _ h ↦ hB.cofinally_mixed hb (tasks_mem hb) (ThinSets.besidePoints_free (hu 2).1 rfl)
          hB.isClearBook.notMem_tasks (.inr h)) hG)
  have h2 : ContinuumEqAleph2In (finalModel hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      (mt chIn_implies_towerNumberEqAleph1In ht), hAll.continuum_le hM.ch hG⟩
  have hprep := Prepared.of_reaching hAll hM.ch hS.escape.stage hG
    (hu 0).2.1 (hu 1).2.1 hs hc (supplies_cohen_catching M _ _)
  exact ⟨_, UniverseProfile.holds_largeTowerNumber ht hcov hma sh htree, h2,
    unseparatedStepsIn_of_keepsEscape hAll hM.ch hS.escape hG, hprep.automorphismsInducedIn,
    fun hsh ↦ hp hsh hAll (hM.gch rfl) hPs hG⟩

assert_standard_axioms exists_largeTowerNumber_induced

/-- A large tower number with Souslin's hypothesis, failure of Martin's axiom,
and four principles for compactness. -/
theorem exists_largeTowerNumber_points : ∃ N : CTM.{u},
    (UniverseProfile.largeTowerNumber true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ThinSetPrincipleIn N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
      UnseparatedStepsIn N.carrier := by
  obtain ⟨N, hN, hc, hu, -, hp⟩ := exists_largeTowerNumber_induced.{u} true
  obtain ⟨ht, hf, hs⟩ := hp rfl
  exact ⟨N, hN, hc, ht, hf, hs, hu⟩

assert_standard_axioms exists_largeTowerNumber_points

end TopologyByExample.Forcing.CompactPoints
