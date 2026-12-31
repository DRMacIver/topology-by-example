/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Interleave
public import TopologyByExample.Forcing.JointProfiles.Reaping
import TopologyByExample.Forcing.ConvergenceModels.MoreIterationModels
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.Subgraphs

/-!
# Big families, free sequences and compact points

Both iterations add sets that the preceding model does not split.
In the first, a P-point still generates an ultrafilter, giving a small
reaping family. In the second, Cohen reals make the covering number
large while the old functions remain unbounded.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration StageReflect ProperPreservation
open PartitionForcing UniverseProfile RowHitting

variable {M : CTM.{u}}

namespace CompactPoints

private theorem big_chains : PreservesChains ∅ (FilterMiller.iterSpec M) :=
  ⟨FilterMiller.supplies_isPicIn, smallNames_filterMiller, FilterMiller.supplies_fmPoset.mono
    fun _ _ h ↦ h ▸ FilterMiller.fmPoset_chainPreserving⟩

private theorem big_addsReal : Supplies (FilterMiller.iterSpec M) AddsReal :=
  FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal

/-- Big families with `𝔟 = cov(ℳ) = ℵ₁ < 𝔰` and a reaping family of size `ℵ₁`. -/
theorem exists_filterMiller_points : ∃ N : CTM.{u},
    (withoutTree false false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier ∧
        SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
          MillerReapingIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨B⟩, hb, hB⟩ := exists_pointGround.{u}
  let S := interleave B hb (FilterMiller.iterSpec M) (FilterMiller.iterSpec M)
  obtain ⟨G, hG, _⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have hCH := gchIn_implies_chIn hGCH
  have hAll : AllPic S := (big_chains.interleave big_chains).pic.stage
  have hs := hAll.not_splitting hCH hG (hB.cofinally_available hb FilterMiller.supplies_addsUnsplit)
  have hr := csIter_millerReaping hCH hAll.proper (supplies_interleave
    FilterMiller.supplies_preservesPPoints FilterMiller.supplies_preservesPPoints
    (fun _ _ h ↦ h.preservesPPoints)) hG
  obtain ⟨hp, hc, hpp, hf, hsq⟩ := interleave_profile hB hGCH (empty_mem _) big_chains big_chains
    big_addsReal hG (.of_reaping hs hr)
  exact ⟨_, hp, hc, hpp, hf, hsq, hr⟩

/-- Big families and Cohen forcing with `𝔟 = ℵ₁ < 𝔰, cov(ℳ)`. -/
theorem exists_filterMiller_cohen_points : ∃ N : CTM.{u},
    (withoutTree false false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier ∧
        SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨B⟩, hb, hB⟩ := exists_pointGround.{u}
  let C := cohenSpec M aleph2In_mem isOrdinal_aleph2In
  let S := interleave B hb C (FilterMiller.iterSpec M)
  obtain ⟨G, hG, _⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have hCH := gchIn_implies_chIn hGCH
  have hC : PreservesChains ∅ C := ⟨supplies_cohen_isPicIn M _ _, smallNames_cohen,
    (SplittingColumns.supplies_cohen_rowPreserving _ _).mono fun _ _ h ↦ h.chains⟩
  have hAll : AllPic S := (hC.interleave big_chains).pic.stage
  have hs := hAll.not_splitting hCH hG (hB.cofinally_available hb FilterMiller.supplies_addsUnsplit)
  have hc := hAll.not_meagreCovering hCH hG (hB.cofinally_tasks hb (supplies_cohen_addsCohen M _ _))
  have hcol : Supplies S fun N Q ↦ RowPreservingOn N.carrier Q columnRows lowerRight :=
    supplies_interleave ((supplies_cohen_rowPreserving M _ _).mono
      fun _ _ h ↦ RowPreservingFor.on (h _))
      (FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸
        FilterMiller.fmPoset_rowPreservingOn directedRows lowerRight_mem)
      (fun _ _ h ↦ RowPreservingFor.on (h.rowPreserving _))
  have hb' := csIter_bounding hCH hAll.proper isLimitOrdinal_aleph2In.2.2
    hcol.stage (ZFSet.mem_insert _ _) hG
  exact ⟨_, interleave_profile hB hGCH (empty_mem _) hC big_chains big_addsReal hG
    (.of_bounding hs hb' (iff_of_true rfl hc))⟩

end CompactPoints

end TopologyByExample.Forcing
