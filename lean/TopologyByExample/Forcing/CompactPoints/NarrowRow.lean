/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Interleave
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.ProperPreservation.NarrowTests
import TopologyByExample.Forcing.Universe.Partition

/-!
# Narrow sets and compact points

At each narrow forcing stage, compactness of the side conditions
preserves both the old splitting tests and the chain tests that
prevent an uncountable Q-set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect ProperPreservation
open PartitionForcing PartitionForcing.Different UniverseProfile RowHitting
open FarQSetRows (cofinally_scheduled)

/-- Narrow forcing with `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)`. -/
theorem exists_narrow_points : ∃ N : CTM.{u},
    (withoutTree false true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        SeqCompactPointsFullIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨B⟩, hb, hB⟩ := exists_pointGround.{u}
  let R := narrowSpec M aleph2In_mem isOrdinal_aleph2In
  let S := interleave B hb R R
  obtain ⟨G, hG, _⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have hCH := gchIn_implies_chIn hGCH
  have hR : PreservesChains ∅ R :=
    ⟨supplies_narrow_isPicIn M _ _, smallNames_narrow, supplies_narrow_chainPreserving M _ _⟩
  have hAll : AllPic S := (hR.interleave hR).pic.stage
  have hcov := hAll.not_meagreCovering hCH hG
    (cofinally_scheduled hb hB (supplies_narrow_addsCohen M _ _))
  have hn := hAll.not_meagreUniformity hCH hG
    (cofinally_scheduled hb hB (supplies_narrow_makesMeagre M _ _))
  obtain ⟨p, hpM, hp⟩ := exists_tripleCode (V := M.carrier)
  have h := supplies_narrow_rowPreservingOn M aleph2In_mem isOrdinal_aleph2In hpM hp
  obtain ⟨hbd, hs⟩ := csIter_bounding_splitting hCH hAll.proper isLimitOrdinal_aleph2In.2.2
    hpM hp (supplies_interleave h h (fun _ _ ht ↦ RowPreservingFor.on (ht.rowPreserving _))).stage
    (ZFSet.mem_insert _ _) hG
  exact ⟨_, interleave_profile hB hGCH (empty_mem _) hR hR (supplies_narrow_addsReal M _ _) hG
    (.of_large (iff_of_true rfl hs) (iff_of_false Bool.false_ne_true (not_not_intro hbd))
      (iff_of_true rfl hcov) (iff_of_true rfl hn)
      (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
      (not_borelIn_of_boundingNumberEqAleph1In hbd))⟩

end TopologyByExample.Forcing.CompactPoints
