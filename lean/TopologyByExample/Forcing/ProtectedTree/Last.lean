/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProtectedTree.Step
public import TopologyByExample.Forcing.CoherentTree.Decisions.Reduction
public import TopologyByExample.Forcing.ProperIteration.Souslin
public import TopologyByExample.Forcing.ProperModels.Reals
import TopologyByExample.Forcing.Capture.Mixed.Marks.Descent
import TopologyByExample.Forcing.Capture.Mixed.Marks.Destruction
import TopologyByExample.Forcing.MixedIteration.Souslin

/-!
# Adding a branch after cofinally many protected markings

If a Souslin tree remained after the branch forcing, coherence would
give a tree from before that forcing which stays branchless in every
extension by the protected tree. It was already Souslin by some earlier
marking stage. But that stage put an uncountable antichain on it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProtectedTree

open TransitiveModel TreePoset CoherentTree CaptureMarks ProperIteration

variable {M N W : CTM.{u}} {S T : ZFSet.{u}} {G H b : Set ZFSet.{u}}

/-- A protected stage rules out a candidate witness in any later model with
the same first uncountable ordinal in which the guide is still Souslin. -/
theorem Stage.destroys {R : ForcingPoset N.carrier} (h : Stage S N R)
    (hh : IsGeneric R H) (hw : (N.extend _ hh).carrier ⊆ W.carrier)
    (h₁ : aleph1In W.carrier = aleph1In N.carrier) (ht : T ∈ trees N.carrier)
    {hs : S ∈ W.carrier} {hT : IsBinarySouslinTreeIn W.carrier S}
    (hn : StaysBranchless (souslinTreePoset S hs hT) T) :
    ¬ IsBinarySouslinTreeIn W.carrier T := by
  obtain ⟨hm, ha, -⟩ := h
  have hNW : N.carrier ⊆ W.carrier := hh.base_subset.trans hw
  have hS := IsBinarySouslinTreeIn.anti hNW h₁ hT
  have hc := souslinTreePoset_hasCCC S hm hS
  have hbr := StaysBranchless.of_over hNW h₁ (mem_trees.mp ht).1 hc
    (souslinTreePoset_hasCCC S hs hT) hn
  obtain rfl := ha hS
  exact destroys_of_branchless trees_mem hc hh hw h₁ ht ht hbr

/-- After cofinally many protected stages, forcing with the coherent
protected tree leaves no Souslin tree. -/
theorem no_tree_after_branch {A : CSIterSpec M (aleph2In M.carrier)} (hAll : CHStages A)
    (hg : IsGeneric (csIterPoset M A (ZFSet.mem_insert _ _)) G)
    (hS : S ∈ M.carrier) (hc : Coherent S) (hT : IsBinarySouslinTreeIn (M.extend _ hg).carrier S)
    (hd : Cofinally A (Stage S))
    (hb : IsGeneric (souslinTreePoset S (hg.base_subset hS) hT) b) :
    ¬ ExistsBinarySouslinTreeIn ((M.extend _ hg).extend _ hb).carrier := by
  intro he
  obtain ⟨U, hu, hs, hn⟩ := exists_branchless_of_extension hc hb he
  obtain ⟨α, hα, h⟩ := hAll.exists_stage_souslinTree hg hu hs
  obtain ⟨β, hβ, hαβ, hstage⟩ := hd α hα
  obtain ⟨H, hh, hw⟩ := exists_step hg hβ
  have hk := generic_upTo hg hβ
  have h₁ := (iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hg).trans
    (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hk).symm
  exact (hstage hβ _ hk).destroys hh hw h₁ (mem_trees.mpr (h β hβ hαβ)) hn hs

end TopologyByExample.Forcing.ProtectedTree
