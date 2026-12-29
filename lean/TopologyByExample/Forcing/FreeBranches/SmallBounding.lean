/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Iteration
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.Subgraphs
import TopologyByExample.Forcing.ProperPreservation.NarrowTests

/-!
# Interleaving free sets with real forcing at small bounding number

For large splitting number we use Filter Miller forcing and Cohen reals. For
small splitting number we use the narrow set order at both kinds of real forcing
stages. In the first case we preserve an unbounded family using directed rows.
In the second we also preserve a splitting family using shrinking intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel ProperIteration ProperPreservation StageReflect FarRelationRows UniverseProfile
open RowHitting

variable {Ψ : CTM.{u} → Prop} (step : HasStep.{u})
  (h : ∃ M : CTM.{u}, IsGround M.carrier true ∧ HasDefinableChoice M.carrier ∧
      ∃ J, JointIterand M J Ψ)

include step h

/-- The model with large splitting number and small bounding number. -/
theorem exists_filterMiller_free :
    ∃ N : CTM.{u}, (withoutTree true false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧ Ψ N := by
  obtain ⟨M, hM, hC, J, hJ⟩ := h
  refine exists_free step hM hC hJ columnRows_mem lowerRight_mem (.inl directedRows)
    (FilterMiller.iterSpec M) (cohenSpec M aleph2In_mem isOrdinal_aleph2In)
    FilterMiller.supplies_isPicIn (supplies_cohen_isPicIn M _ _)
    (FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal) (fun F hf hAll G hG ↦ ?_)
  have hs := hAll.not_splitting hM.ch hG FilterMiller.supplies_addsUnsplit.cofinally_nonlimit
  have hcov := hAll.not_meagreCovering hM.ch hG (supplies_cohen_addsCohen M _ _).cofinally_limitSucc
  have hb := csIter_bounding hM.ch hAll.proper isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦
    PartitionPromise.alternate_stage
      (hJ.supplies (Φ := fun N Q ↦ RowPreservingOn N.carrier Q columnRows lowerRight)
        (fun _ _ h ↦ RowPreservingFor.on (h.rowPreserving _))
        (FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸
          FilterMiller.fmPoset_rowPreservingOn directedRows lowerRight_mem))
      (supplies_limitSuccMix ((supplies_cohen_rowPreserving M _ _).mono fun _ _ h ↦
        RowPreservingFor.on (h _)) hf) hγ hK) (ZFSet.mem_insert _ _) hG
  exact .of_bounding hs hb (iff_of_true rfl hcov)

/-- The model with both splitting and bounding numbers small. -/
theorem exists_narrow_free :
    ∃ N : CTM.{u}, (withoutTree true true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧ Ψ N := by
  obtain ⟨M, hM, hC, J, hJ⟩ := h
  obtain ⟨p, hpM, hp⟩ := exists_tripleCode (V := M.carrier)
  let A := narrowSpec M aleph2In_mem isOrdinal_aleph2In
  refine exists_free step hM hC hJ (intervalRows_mem hpM) (shrinking_mem hpM)
    (.inr ⟨p, hpM, hp, rfl, rfl⟩) A A (supplies_narrow_isPicIn M _ _)
    (supplies_narrow_isPicIn M _ _) (supplies_narrow_addsReal M _ _) (fun F hf hAll G hG ↦ ?_)
  have hcov := hAll.not_meagreCovering hM.ch hG (supplies_narrow_addsCohen M _ _).cofinally_nonlimit
  have hn := hAll.not_meagreUniformity hM.ch hG
    (supplies_narrow_makesMeagre M _ _).cofinally_nonlimit
  have hr := supplies_narrow_rowPreservingOn M aleph2In_mem isOrdinal_aleph2In hpM hp
  obtain ⟨hb, hs⟩ := csIter_bounding_splitting hM.ch hAll.proper isLimitOrdinal_aleph2In.2.2
    hpM hp (fun γ hγ K hK ↦ PartitionPromise.alternate_stage
      (hJ.supplies (fun _ _ h ↦ RowPreservingFor.on (h.rowPreserving _)) hr)
      (supplies_limitSuccMix hr hf) hγ hK) (ZFSet.mem_insert _ _) hG
  exact .of_iteratedRandom hs hb hcov hn

end TopologyByExample.Forcing.FreeBranches
