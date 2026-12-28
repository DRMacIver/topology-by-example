/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Last
public import TopologyByExample.Forcing.LadderRows.Hits
public import TopologyByExample.Forcing.NoNewReals.Main
public import TopologyByExample.Forcing.NoNewReals.Mixed
public import TopologyByExample.Forcing.LadderRows.Bounds
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.LadderRows.Ground
import TopologyByExample.Forcing.LadderRows.Stationary
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate

/-!
# CH and ladder uniformisation with either value of Souslin's hypothesis

The ladder stages reflect and uniformise every colouring of one fixed
ladder system. They preserve a ground model Souslin tree. Alternating
them with Jensen's tree forcing destroys all Souslin trees instead.
Both iterations preserve CH and the hits of a compact dense system.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration LadderPoset UniverseProfile PartitionForcing.Different
  NoNewReals SubOstaszewski

/-- Under CH, uniformisation of a ladder system and existence of a compact dense
system are simultaneously consistent with either value of Souslin's hypothesis. -/
theorem exists_ch_ladder (sh : Bool) :
    ∃ N : CTM.{u}, (continuumHypothesis sh).Holds N.carrier ∧
      LadderUniformisationIn N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, -, hg, -, hM⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hg
  obtain ⟨W, hW, hWS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM
  obtain ⟨E, L, l, T, S, hL, hl, hE, hTM, hT, hd⟩ := exists_ground hM
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho : (aleph2In M.carrier).IsOrdinal := isOrdinal_aleph2In
  let B := S.spec hκ ho
  let J := TreePoset.iterSpec M hκ ho
  let A := if sh then alternate B J else B
  have hPic : PicAt A T ∅ := by
    have hs := S.supplies_picStep hκ ho hd
    cases sh
    · exact ⟨fun ξ hξ G hG ↦ (hs.stage ξ hξ G hG).1, hTM, hT, empty_mem _,
        fun ξ hξ G hG ↦ (hs.stage ξ hξ G hG).2⟩
    · exact picAt_alternate hs (picStep_of_isPicIn (supplies_treePoset_isPicIn hκ ho) T) hTM hT
  have hAll := hPic.chStages hCH
  have hn : NoNew (full A) := by
    cases sh
    · exact (S.hasMasters hκ ho hT hd).noNew
    · refine noNew_mix_tree B (evens_mem hκ) (empty_mem _) (fun _ _ _ _ ↦ rfl) hT
        ladderBounds hAll.proper fun ξ hξ hs hb ↦
          ⟨S.unionStage hAll.proper hT hd hξ hs hb, fun G hG ↦ ?_⟩
      change ChainProper ((csIterStageQ M A hξ).eval hG)
      rw [S.eval_stage hAll.proper hξ hs hG]
      exact (S.up (N := (M.extend _ hG).carrier) (subset_genericExtension _ hG.one_mem)
        (aleph1_stage hAll.proper _ hG)).chainProper
  have hu : Cofinally A fun N Q ↦
      aleph1In N.carrier = aleph1In M.carrier → UniformisesStep E L N Q := by
    have h := S.supplies_uniformisesStep hκ ho
    cases sh
    exacts [h.cofinally, h.cofinally_left]
  have hh : Supplies A fun N Q ↦ aleph1In N.carrier = aleph1In M.carrier →
      IsStationaryIn N.carrier T → KeepsHit ⊤ N Q := by
    have h := S.supplies_keepsHit (w := ⊤) hκ ho hd
    cases sh
    · exact h
    · exact supplies_mix (evens_mem hκ) h
        ((supplies_treePoset_keepsHit hκ ho).mono fun _ _ h _ _ ↦ h)
  obtain ⟨G, hG, -⟩ := exists_generic M (full A) (full A).one_mem_P
  have hch := hn.chIn hG (aleph1_stage hAll.proper _ hG) hCH
  have ht : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
    cases sh
    · refine iff_of_false Bool.false_ne_true (not_not_intro ⟨W,
        subset_genericExtension _ hG.one_mem hW, ?_⟩)
      refine souslin_iteration_of_step hAll.proper (fun ξ hξ K hK H hH ↦ ?_) hW hWS _
        (ZFSet.mem_insert _ _) G hG
      exact (S.supplies_preservesSouslin hκ ho hd).stage ξ hξ K hK
        (aleph1_stage hAll.proper _ hK)
        (hT.extend hTM (hAll.isProper_stage (ZFSet.mem_insert_of_mem _ hξ)) hK)
        H hH W (subset_genericExtension _ hK.one_mem hW)
    · refine iff_of_true rfl (hAll.not_existsBinarySouslinTreeIn hG fun α hα ↦ ?_)
      obtain ⟨β, hβ, hαβ, h⟩ :=
        (supplies_treePoset_destroys hκ ho).cofinally_right (A := B) α hα
      exact ⟨β, hβ, hαβ, fun hβ K hK ↦ h hβ K hK (aleph1_stage hAll.proper _ hK)⟩
  exact ⟨_, holds_continuumHypothesis hch sh ht,
    ladderUniformisationIn_last hAll hu S.index_mem hl hE hL hG,
    (existsHitSystemIn_iteration le_top hM hAll.proper
      (fun ξ hξ K hK ↦ hh.stage ξ hξ K hK (aleph1_stage hAll.proper _ hK)
        (hT.extend hTM (hAll.isProper_stage (ZFSet.mem_insert_of_mem _ hξ)) hK))
      hG).existsCompactDenseSystemIn le_top⟩

/-- The special case with a Souslin tree. -/
theorem exists_ch_tree_ladder :
    ∃ N : CTM.{u}, (continuumHypothesis false).Holds N.carrier ∧
      LadderUniformisationIn N.carrier ∧ ExistsCompactDenseSystemIn N.carrier :=
  exists_ch_ladder false

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.exists_ch_ladder
