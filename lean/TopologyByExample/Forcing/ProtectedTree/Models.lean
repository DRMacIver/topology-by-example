/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProtectedTree.Last
public import TopologyByExample.Forcing.TreeNormality.Extension
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Capture.Mixed.Pictures.Iteration
import TopologyByExample.Forcing.NoNewReals.Main
import TopologyByExample.Forcing.ProperIteration.CH
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.SouslinExtension.Cardinals

/-!
# Separation and unpredictability without Souslin trees

Protect one coherent Souslin tree throughout a countable support iteration.
Cofinally often mark all trees, with the protected tree as guide. Forcing with
the guide at the end gives separation and unpredictability and leaves no
Souslin trees. If every stage is a marking, the iteration also preserves CH.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProtectedTree

open TransitiveModel ProperIteration CoherentTree CoherentNormality UniverseProfile NoNewReals

variable {M : CTM.{u}} {S : ZFSet.{u}}

/-- The branch extension after a mixed iteration with cofinally many protected stages. -/
theorem exists_treeExtension {A : CSIterSpec M (aleph2In M.carrier)} (hAll : CHStages A)
    {G : Set ZFSet.{u}} (hg : IsGeneric (full A) G) (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) (hc : Coherent S)
    (hp : Supplies A (Preserves S)) (hd : Cofinally A (Stage S)) :
    ∃ N : CTM.{u}, TreeExtension (M.extend _ hg) N ∧ ¬ ExistsBinarySouslinTreeIn N.carrier := by
  have hs := preserved hAll.proper hp hS hT hg
  let P := souslinTreePoset S (hg.base_subset hS) hs
  obtain ⟨b, hb, -⟩ := exists_generic (M.extend _ hg) P P.one_mem_P
  exact ⟨_, .mk (hg.base_subset hS) hs hb, no_tree_after_branch hAll hg hS hc hs hd hb⟩

/-- CH and Souslin's hypothesis are compatible with separation and unpredictability. -/
theorem exists_ch_separation :
    ∃ N : CTM.{u}, (continuumHypothesis true).Holds N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, -, hg, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨S, hS, hT, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hD
  have hCH := gchIn_implies_chIn hg
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho : (aleph2In M.carrier).IsOrdinal := isOrdinal_aleph2In
  let A := spec hS hT hκ ho
  have hs := supplies hS hT hκ ho
  have hPic : AllPic A := fun ξ hξ G hG ↦ (hs.stage ξ hξ G hG).pic
  have hAll := hPic.chStages hCH
  obtain ⟨o, ht⟩ := topName hS hT hκ ho
  have hn := CaptureMarks.noNew_of_guided ht hAll.proper (hs.mono fun _ _ h ↦ h.marking)
  obtain ⟨G, hG, -⟩ := exists_generic M (full A) (full A).one_mem_P
  have hch := hn.chIn hG (aleph1_stage hAll.proper _ hG) hCH
  obtain ⟨N, hN, hnt⟩ := exists_treeExtension hAll hG hS hT (coherent_of_merging hS hT hm)
    (hs.mono fun _ _ h ↦ h.preserves) hs.cofinally
  refine ⟨N, holds_continuumHypothesis ?_ true (iff_of_true rfl hnt),
    hN.separationPrincipleIn, hN.unpredictabilityPrincipleIn⟩
  cases hN with
  | mk hs ht hb => exact (souslinTree_chIn_iff _ hs ht hb).mpr hch

end TopologyByExample.Forcing.ProtectedTree

assert_standard_axioms TopologyByExample.Forcing.ProtectedTree.exists_ch_separation
