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
import TopologyByExample.Forcing.LadderDiamond.Preservation
import TopologyByExample.Forcing.LadderRows.Collapse
import TopologyByExample.Forcing.LadderRows.Ground
import TopologyByExample.Forcing.LadderRows.Stationary
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PowerCollapse.GCH

/-!
# GCH and ladder uniformisation with either value of Souslin's hypothesis

The ladder stages reflect and uniformise every colouring of one fixed
ladder system. Taking its indices where a diamond sequence guesses the
whole ordinal lets the pure ladder iteration preserve diamond. Alternating
ladder stages with Jensen's tree forcing destroys all Souslin trees.
Both iterations preserve CH and the hits of a compact dense system.
Collapsing a sufficiently large successor to `ℵ₂` then restores GCH
without changing these conclusions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration LadderPoset UniverseProfile PartitionForcing.Different
  NoNewReals SubOstaszewski

/-- At heights where the original guess omits a bit no active ladder reaches
the height. Unions supply the lower bounds for preserving diamond there. -/
private theorem diamondIn_ladder {M : CTM.{u}} {E L T d b κ : ZFSet.{u}}
    (S : System M.carrier E L) (hd : DiamondTable M.carrier d b)
    (hE : ∀ δ ∈ E, apply d δ = δ) (hT : IsStationaryIn M.carrier T)
    (hTE : ∀ δ ∈ T, δ ∉ E) {hκ : κ ∈ M.carrier} {ho : ZFSet.IsOrdinal κ}
    (hp : CSIterAllProper M (S.spec hκ ho))
    (hfull : IsProperIn M.carrier (full (S.spec hκ ho))) {G : Set ZFSet.{u}}
    (hG : IsGeneric (full (S.spec hκ ho)) G) : DiamondIn (M.extend _ hG).carrier := by
  let B := S.spec hκ ho
  let U := ZFSet.sep (fun δ ↦ δ ∉ E) (aleph1In M.carrier)
  have hu : IsStationaryIn M.carrier U := by
    refine ⟨ZFSet.sep_subset, fun C hc hcc ↦ ?_⟩
    obtain ⟨δ, hδ, h⟩ := hT.2 C hc hcc
    exact ⟨δ, ZFSet.mem_sep.mpr ⟨hT.1 hδ, hTE δ hδ⟩, h⟩
  have ht : TopName B (ZFSet.prod κ {∅}) :=
    .constant (empty_mem _) fun _ hξ ↦ csIterStageQ_Qone _ hξ
  have ha (ξ) (hξ : ξ ∈ κ) : UnionStage B ladderBounds U hξ :=
    S.unionStage hp hu (fun _ h ↦ (ZFSet.mem_sep.mp h).2) hξ (.refl _ _) rfl
  obtain ⟨c, hc, hdec⟩ := exists_decisions_code B ladderBounds
  refine LadderDiamond.diamondIn hd hfull hc
    (fun θ K hK hck hoff A hA ↦ ?_) hG
  have hku : PPointLimit.Model.height M.carrier K ∈ U :=
    ZFSet.mem_sep.mpr ⟨hK.height_mem, fun h ↦ hoff (hE _ h)⟩
  exact lower_of_unions ha hK hku hA fun ξ hξk hξ ↦
    hA.decidesBelow ht hK (hdec θ K hK hck) hξk hξ (ha ξ hξ).dense

private theorem exists_gch_ladder_aux (sh : Bool) :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ (continuumHypothesis sh).Holds N.carrier ∧
      LadderUniformisationIn N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      (sh = false → DiamondIn N.carrier) := by
  obtain ⟨M, -, hg, -, hM⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hg
  obtain ⟨d, b, hdb⟩ := DiamondTable.exists_table hM
  obtain ⟨E, L, l, T, S, hL, hl, hE, hTM, hT, hd, hall⟩ :=
    exists_ground_of_sequence hdb.sequence hdb.predicts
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
  have hD : sh = false → DiamondIn (M.extend _ hG).carrier := by
    rintro rfl
    exact diamondIn_ladder S hdb hall hT hd (hκ := hκ) (ho := ho) hAll.proper
      (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  have ht : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
    cases sh
    · exact iff_of_false Bool.false_ne_true
        (not_not_intro (diamondIn_implies_existsBinarySouslinTreeIn (hD rfl)))
    · refine iff_of_true rfl (hAll.not_existsBinarySouslinTreeIn hG fun α hα ↦ ?_)
      obtain ⟨β, hβ, hαβ, h⟩ :=
        (supplies_treePoset_destroys hκ ho).cofinally_right (A := B) α hα
      exact ⟨β, hβ, hαβ, fun hβ K hK ↦ h hβ K hK (aleph1_stage hAll.proper _ hK)⟩
  obtain ⟨N, hN, hn⟩ := (hg.eventual.extend hG).exists_gch hch
  have hits := existsHitSystemIn_iteration le_top hM hAll.proper
    (fun ξ hξ K hK ↦ hh.stage ξ hξ K hK (aleph1_stage hAll.proper _ hK)
      (hT.extend hTM (hAll.isProper_stage (ZFSet.mem_insert_of_mem _ hξ)) hK)) hG
  exact ⟨N, hN, holds_continuumHypothesis (gchIn_implies_chIn hN) sh
      (ht.trans hn.existsBinarySouslinTreeIn_iff.not.symm),
    hn.ladderUniformisationIn (ladderUniformisationIn_last hAll hu S.index_mem hl hE hL hG),
    (hn.existsHitSystemIn le_top hits).existsCompactDenseSystemIn le_top,
    fun hs ↦ hn.diamondIn (hD hs)⟩

/-- GCH, ladder uniformisation and a compact dense system with either
value of Souslin's hypothesis. -/
theorem exists_gch_ladder (sh : Bool) :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ (continuumHypothesis sh).Holds N.carrier ∧
      LadderUniformisationIn N.carrier ∧ ExistsCompactDenseSystemIn N.carrier :=
  (exists_gch_ladder_aux sh).imp fun _ ⟨hg, h, hl, hc, _⟩ ↦ ⟨hg, h, hl, hc⟩

/-- GCH, ladder uniformisation, a compact dense system and Jensen's diamond
hold in a common model with a Souslin tree. -/
theorem exists_gch_tree_ladder_diamond :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ (continuumHypothesis false).Holds N.carrier ∧
      LadderUniformisationIn N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      DiamondIn N.carrier :=
  (exists_gch_ladder_aux false).imp fun _ ⟨hg, h, hl, hc, hd⟩ ↦ ⟨hg, h, hl, hc, hd rfl⟩

/-- Under CH, uniformisation of a ladder system and existence of a compact dense
system are simultaneously consistent with either value of Souslin's hypothesis. -/
theorem exists_ch_ladder (sh : Bool) :
    ∃ N : CTM.{u}, (continuumHypothesis sh).Holds N.carrier ∧
      LadderUniformisationIn N.carrier ∧ ExistsCompactDenseSystemIn N.carrier :=
  (exists_gch_ladder sh).imp fun _ h ↦ h.2

/-- With a Souslin tree, ladder uniformisation and a compact dense system hold
together with Jensen's diamond. -/
theorem exists_ch_tree_ladder_diamond :
    ∃ N : CTM.{u}, (continuumHypothesis false).Holds N.carrier ∧
      LadderUniformisationIn N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      DiamondIn N.carrier :=
  exists_gch_tree_ladder_diamond.imp fun _ h ↦ h.2

/-- The special case with a Souslin tree. -/
theorem exists_ch_tree_ladder :
    ∃ N : CTM.{u}, (continuumHypothesis false).Holds N.carrier ∧
      LadderUniformisationIn N.carrier ∧ ExistsCompactDenseSystemIn N.carrier :=
  exists_ch_ladder false

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.exists_gch_ladder
assert_standard_axioms TopologyByExample.Forcing.exists_gch_tree_ladder_diamond
assert_standard_axioms TopologyByExample.Forcing.exists_ch_ladder
assert_standard_axioms TopologyByExample.Forcing.exists_ch_tree_ladder_diamond
