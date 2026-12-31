/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Old
public import TopologyByExample.Forcing.EfimovSpace.Transfer
public import TopologyByExample.Forcing.EfimovSpace.PairStage
import TopologyByExample.Forcing.Preservation.CCCClubs

/-!
# Moving the branch through a Laver-Prikry step

Forcing with the tree does not change the dual order or the data along
a branch. A sequence of generated traces without a positive column is
old. The ultrafilter property available in the smaller model then gives
a limit, since the stationary sets used there remain stationary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book Forcing.EfimovSpace HechlerSouslin

variable {M : CTM.{u}} {E : Setup M} {B : Book M} {G b : Set ZFSet.{u}} {S α : ZFSet.{u}}
  {hS : S ∈ M.carrier} {ht : IsBinarySouslinTreeIn M.carrier S}
  {hb : IsGeneric (souslinTreePoset S hS ht) b} {C : Book (M.extend _ hb)}

/-- After adding the branch first, the original choice of ultrafilter still suffices. -/
theorem LimitPairs.preservesGenerated_lift (hB : LimitPairs E B)
    (hG : IsGeneric (B.poset B.index_top) G) (hC : IsGeneric (C.poset C.index_top) G)
    (hlift : B.IsLift hb C) (hst : Stages B S) (hCH : CHIn M.carrier)
    (hdia : DiamondIn M.carrier) (hα : α ∈ aleph2In M.carrier) (hl : IsLim α)
    (hg : C.Good (insert α α)) (hnb : NoBranchAt hG hα) :
    PreservesGenerated (E.over (subset_genericExtension _ hb.one_mem) hlift.one hlift.two) hC
      (succ_mem_aleph2In (hlift.two.symm ▸ hα)) := by
  obtain ⟨-, U, hU, hu, k, hk, hcp⟩ := hB.exists_copy hG hCH hdia hα hl
  obtain ⟨hb', he, hr⟩ := hlift.stage_res hG hC (succ_mem_aleph2In hα)
  have hi := B.index_succ hα
  have hj := C.index_succ (hlift.two.symm ▸ hα)
  have ht' := stage_souslin B.mem B.func hst hS ht hi (res_gen hG hi)
  have hS' := ground_subset hG hi hS
  have hsub : St hG hi ⊆ St hC hj := by
    unfold St
    rw [he]
    exact subset_genericExtension _ hb'.one_mem
  have h1 := (aleph1_st hC hj).trans hlift.one
  have heq := (aleph1_st hG hi).trans h1.symm
  refine hu.ultra.preservesGenerated hC (hlift.two.symm ▸ hα) hg (hsub hU) (hsub hk) ?_
    fun s hsa hs W hW hc hgen ↦ ?_
  · unfold St
    rw [he, hr, hlift.one]
    erw [Tower.dual_souslinTree _ hS' ht' hb']
    exact hcp
  rw [hlift.dataSet_eq hG hC hst] at hgen
  refine hc.positive_dual_of hW hgen hu.ultra hsub heq ?_ ?_
  · intro A _ ha
    refine ⟨heq ▸ ha.1, fun D hD hDc ↦ ?_⟩
    unfold St at hD hDc
    rw [he] at hD hDc
    obtain ⟨K, hK, hcK, hKD⟩ := ccc_club_contains_ground_club _ _
      (souslinTreePoset_hasCCC S hS' ht') hb' hD hDc
    obtain ⟨x, hx, hxK⟩ := ha.2 K hK hcK
    exact ⟨x, hx, hKD hxK⟩
  rw [h1]
  intro ξ hξ Y hY hys hgen hn
  exact hu.recover hG hC hlift hst hα hl hU hnb (hlift.one ▸ hs) hsa hξ hY hys hgen hn

end TopologyByExample.IndependentSplitting
