/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Last
public import TopologyByExample.Forcing.LadderRows.Hits
public import TopologyByExample.Forcing.NoNewReals.Main
public import TopologyByExample.Forcing.LadderRows.Bounds
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.LadderRows.Ground
import TopologyByExample.Forcing.LadderRows.Stationary
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate

/-!
# CH with ladder uniformisation and a Souslin tree

Iterate the ladder forcing at all stages. This preserves a ground model Souslin tree
and adds no reals. The chain condition reflects every colouring to a preceding stage,
so the last model uniformises every colouring of the fixed system. The iteration also
keeps a countably compact dense system given by the diamond principle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration LadderPoset UniverseProfile PartitionForcing.Different
  NoNewReals SubOstaszewski

/-- There is a model of CH with a Souslin tree and a ladder system on a stationary
set admitting uniformisation of every colouring. -/
theorem exists_ch_tree_ladder :
    ∃ N : CTM.{u}, (continuumHypothesis false).Holds N.carrier ∧
      LadderUniformisationIn N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, -, hg, -, hM⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hg
  obtain ⟨W, hW, hWS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM
  obtain ⟨E, L, l, T, S, hL, hl, hE, hTM, hT, hd⟩ := exists_ground hM
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho : (aleph2In M.carrier).IsOrdinal := isOrdinal_aleph2In
  let A := S.spec hκ ho
  have hs := (S.supplies_picStep hκ ho hd).stage
  have hPic : PicAt A T ∅ := ⟨fun ξ hξ G hG ↦ (hs ξ hξ G hG).1, hTM, hT, empty_mem _,
    fun ξ hξ G hG ↦ (hs ξ hξ G hG).2⟩
  have hAll := hPic.chStages hCH
  obtain ⟨G, hG, -⟩ := exists_generic M (full A) (full A).one_mem_P
  have hch := (S.hasMasters hκ ho hT hd).noNew.chIn hG (aleph1_stage hAll.proper _ hG) hCH
  have ht : ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
    refine ⟨W, subset_genericExtension _ hG.one_mem hW,
      souslin_iteration_of_step hAll.proper (fun ξ hξ K hK H hH ↦ ?_) hW hWS _
        (ZFSet.mem_insert _ _) G hG⟩
    exact (S.supplies_preservesSouslin hκ ho hd).stage ξ hξ K hK
      (aleph1_stage hAll.proper _ hK)
      (hT.extend hTM (hAll.isProper_stage (ZFSet.mem_insert_of_mem _ hξ)) hK)
      H hH W (subset_genericExtension _ hK.one_mem hW)
  exact ⟨_, holds_continuumHypothesis hch false
    (iff_of_false Bool.false_ne_true (not_not_intro ht)),
    ladderUniformisationIn_last hAll (fun ξ hξ ↦ ⟨ξ, hξ, fun _ h ↦ h,
      (S.supplies_uniformisesStep hκ ho).stage ξ⟩) S.index_mem hl hE hL hG,
    (existsHitSystemIn_iteration le_top hM hAll.proper
      (fun ξ hξ K hK ↦ (S.supplies_keepsHit hκ ho hd).stage ξ hξ K hK
        (aleph1_stage hAll.proper _ hK)
        (hT.extend hTM (hAll.isProper_stage (ZFSet.mem_insert_of_mem _ hξ)) hK))
      hG).existsCompactDenseSystemIn le_top⟩

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.exists_ch_tree_ladder
