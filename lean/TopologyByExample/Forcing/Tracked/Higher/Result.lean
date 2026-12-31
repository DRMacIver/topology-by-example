/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Higher.Splitting
public import TopologyByExample.Forcing.Tracked.Higher.Thin
public import TopologyByExample.Forcing.Principles.SmallHitting
public import TopologyByExample.Forcing.UnseparatedSteps.Internal
import TopologyByExample.Forcing.Tracked.BoundaryIteration
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.Combinatorics.TowerOfCH
import TopologyByExample.Forcing.ConvergenceModels.OmegaHitting
import TopologyByExample.Forcing.PartitionForcing.Different.PowerSet
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.UnseparatedSteps.HechlerSteps

/-!
# Free sequences, thin sets and large bounding number

Use Hechler forcing between triples of totally proper iterands. Each stage
preserves adherence and the sets meeting all infinite sets of a countable
elementary submodel. Thus the last model has both a small splitting family
and small subfamilies of all ω-hitting families. Applying the preservation
argument to pair codes also gives inseparable classes of steps on every
increasing tower.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel ProperIteration ProperPreservation StageReflect FarRelationRows
open RowHitting FarQSetRows

variable {M : CTM.{u}} {A : Boundary.{u}}

private theorem rows {t : ZFSet.{u}} (B : FarRelationRows.Book M) (hr : A.Ready M.carrier)
    {P : CSIterSpec M (aleph2In M.carrier)}
    (hp : Supplies P fun N Q ↦ RowPreservingFor N.carrier Q t) :
    Supplies (iteration B hr P) fun N Q ↦ RowPreservingFor N.carrier Q t :=
  supplies_mix _ ((free.prepare.good B hr _ _).mono fun _ _ h ↦ h.2.rowPreserving t)
    (supplies_mix _ ((free.good B hr _ _).mono fun _ _ h ↦ h.2.rowPreserving t)
      (supplies_mix _ ((thin.good B hr _ _).mono fun _ _ h ↦ h.2.rowPreserving t) hp))

/-- Adherence together with both free sequence principles, the thin set
principle and `𝔟 = cov(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_last (A : Boundary.{u}) (hg : GCHIn M.carrier)
    (hbook : Nonempty (FarRelationRows.Book M)) (hr : A.Ready M.carrier)
    (hT : A.T.Good M.carrier) (hc : A.T.Close M.carrier) (hs : A.Holds M.carrier) :
    ∃ N : CTM.{u}, A.Holds N.carrier ∧ A.Ready N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
      ThinSetPrincipleIn N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ¬ BorelIn N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ TowerNumberEqAleph1In N.carrier ∧
      SmallHittingIn N.carrier ∧ UnseparatedStepsIn N.carrier := by
  obtain ⟨B⟩ := hbook
  have hCH := gchIn_implies_chIn hg
  let P := hechlerSpec M aleph2In_mem isOrdinal_aleph2In
  let S := iteration B hr P
  have hp := supplies_hechler_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hpic := Iteration.pic B hr P hp
  have hSm := Iteration.small B hr P hp (hechlerBounded M _ _).spec_small hCH
  have hstep := Iteration.step B hr P (supplies_hechler_step A M _ _)
  obtain ⟨G, hG, -⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have r : Run B hr P hG := ⟨hpic, hg, hSm, fun {α} hα ↦
    holds_iteration hT hc hr hs hstep hpic.proper (ZFSet.mem_insert_of_mem _ hα)
      (generic_upTo hG hα)⟩
  have hf := holds_iteration hT hc hr hs hstep hpic.proper (ZFSet.mem_insert _ _) hG
  have hrf := hr.mono (ground_subset hG)
    (proper_preserves_aleph1 M _ (hpic.isProper_stage (ZFSet.mem_insert _ _)) hG)
  have hb := hpic.not_bounding hCH hG
    (Iteration.cofinally B hr P (supplies_hechler_addsDominating M _ _))
  have hcov := hpic.not_meagreCovering hCH hG
    (Iteration.cofinally B hr P (supplies_hechler_addsCohen M _ _))
  have hcont := hpic.continuumEqAleph2In hCH hG
    (Iteration.cofinally B hr P (supplies_hechler_addsReal M _ _))
  have hpow : PowerAleph1EqContinuumIn (finalModel hG).carrier :=
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      (PartitionForcing.Different.powerset_aleph1_le hg hpic.proper (hpic.aleph2CC hCH) hSm hG)
      hcont.1
  obtain ⟨p, hpM, hp'⟩ := exists_isCoding M.carrier
  have hpair : Supplies P fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p) :=
    (supplies_hechler_hasLinkedColouring aleph2In_mem isOrdinal_aleph2In).mono
      (fun _ _ h ↦ h.rowPreservingFor hp')
  have hu := unseparatedStepsIn_finalModel hpic hCH hpM hp' (rows B hr hpair).stage hG
  have hrow := rows B hr (supplies_hechler_rowPreservingFor aleph2In_mem isOrdinal_aleph2In)
  have hsplit := csIter_splittingNumberEqAleph1In hCH hpic.proper isLimitOrdinal_aleph2In.2.2
    hrow.stage (ZFSet.mem_insert _ _) hG
  exact ⟨finalModel hG, hf, hrf, r.splitting, r.compact, r.thinSetPrinciple, hb, hcont, hpow,
    hcov, not_borelIn_of_not_meagreCoveringEqAleph1In hcov, hsplit,
    splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hsplit,
    hpic.smallHittingIn hCH hrow.stage hG, hu⟩

end TopologyByExample.Forcing.Tracked.Boundary
