/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Branches
public import TopologyByExample.Forcing.GenericLSpace.TreePoset
public import TopologyByExample.Forcing.PersistentTrees.Branch
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.Ground
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.GenericLSpace.GroundModel
import TopologyByExample.Forcing.PnRows.Thin
import TopologyByExample.Forcing.Preservation.GCH
import TopologyByExample.Forcing.Preservation.SouslinProduct
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.UniverseSpectrum.Joint.Trees

/-!
# A node system after branching

The finite tree forcing can be performed before or after adding a
branch to a coherent Souslin tree. Force with finite trees first to
obtain a model of GCH where the coherent tree is still Souslin, with
the required node system in every extension adding a branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PersistentTrees

open TransitiveModel GenericLSpace Runs CoherentTree PnRows
open TopologyByExample.Forcing.CompactLSpaces

/-- There are ground nodes with thinning. -/
@[expose] def Nodes (M : CTM.{u}) : Prop :=
  ∃ U, IsGroundNodes M.carrier U ∧ IsThinning M (NodeClass M U)

/-- The coherent tree is still available and its forcing gives the node system. -/
@[expose] def Prepared (M : CTM.{u}) : Prop :=
  GCHIn M.carrier ∧ ∃ S, ∃ hS : S ∈ M.carrier, ∃ ht : IsBinarySouslinTreeIn M.carrier S,
    Coherent S ∧ ∀ b, ∀ hb : IsGeneric (souslinTreePoset S hS ht) b, Nodes (M.extend _ hb)

variable {M : CTM.{u}} {S : ZFSet.{u}}

private theorem lift_tree {b} {T : ForcingPoset M.carrier} (ht : HasCCC M.carrier T)
    (hb : IsGeneric T b) : treePoset (M.extend _ hb).carrier = (treePoset M.carrier).after hb :=
  treePoset_lift (W := (M.extend _ hb).carrier) (subset_genericExtension _ hb.one_mem)
    (ccc_aleph1In_eq _ _ ht hb)

/-- The finite-tree forcing commutes with every ccc forcing. -/
theorem tree_product {T : ForcingPoset M.carrier} (ht : HasCCC M.carrier T) :
    HasCCC M.carrier (prodPoset (treePoset M.carrier) T) := by
  refine prod_hasCCC_of_thinIn ht fun b hb A ha hs hn ↦ ?_
  have hc : HasCCC (M.extend _ hb).carrier ((treePoset M.carrier).after hb) := by
    rw [← lift_tree ht hb]
    exact treePoset_hasCCC
  exact hc A ha ⟨hs, hn⟩

theorem nodes_after {T : ForcingPoset M.carrier} (ht : HasCCC M.carrier T)
    {G b} (hG : IsGeneric (treePoset M.carrier) G)
    (hb : IsGeneric (T.after hG) b) : Nodes ((M.extend _ hG).extend _ hb) := by
  obtain ⟨hb₀, hG', he⟩ := Product.commute_eq hG (P := T) rfl hb
  rw [he]
  suffices ∀ Q : ForcingPoset (M.extend _ hb₀).carrier, Q = treePoset (M.extend _ hb₀).carrier →
      ∀ h : IsGeneric Q G, Nodes ((M.extend _ hb₀).extend _ h) from
    this _ (lift_tree ht hb₀).symm hG'
  rintro _ rfl h
  exact ⟨_, isGroundNodes h, isThinning_nodeClass (isGroundNodes h)
    (isSplittingNodes h) (catchesTasks h)⟩

/-- A single preparation for the two possible values of the bounding number. -/
theorem prepare : CTM.Builds.{u} Signed.Ground Prepared := by
  apply CTM.Builds.single
  rintro M ⟨hg, hd⟩
  obtain ⟨S, hS, ht, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hd
  have hc := souslinTreePoset_hasCCC S hS ht
  refine ⟨treePoset M.carrier, fun G hG ↦ ⟨Signed.treePoset_splits.strict hG,
    ccc_small_preserves_gchIn M _ treePoset_hasCCC treePoset_small hg hG, S,
    subset_genericExtension _ hG.one_mem hS, ?_, coherent_of_merging hS ht hm,
    fun _ hb ↦ nodes_after hc hG hb⟩⟩
  exact prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hS ht (tree_product hc) hG

assert_standard_axioms prepare

end TopologyByExample.Forcing.PersistentTrees
