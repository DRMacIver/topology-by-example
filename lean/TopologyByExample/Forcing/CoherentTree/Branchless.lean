/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.MartinAxiom.SouslinTrees

/-!
# Trees without a cofinal branch

A Souslin tree has no internal cofinal branch. The latter property can
remain true when a forcing adds an uncountable antichain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

/-- There is no internal cofinal branch through this tree. -/
def Branchless (W : Set ZFSet.{u}) [TransitiveModel W] (U : ZFSet.{u}) :=
  ∀ b ∈ W, ¬ IsBranch W U {t | t ∈ b}

/-- A cofinal branch through a Souslin tree would itself be generic. -/
theorem branchless_of_souslin {V : Set ZFSet.{u}} [TransitiveModel V] {T : ZFSet.{u}}
    (ht : T ∈ V) (hs : IsBinarySouslinTreeIn V T) : Branchless V T := by
  intro b hb h
  have hg := IsBranch.isGeneric ht hs h
  refine hs.not_hasFiltersFor ht fun D hd _ hD ↦ ⟨b, hb, fun _ hx ↦ hg.subset hx, hg.one_mem,
    fun _ hp _ hq h ↦ hg.upward hp hq h, fun _ hp _ hq ↦ hg.directed hp hq, fun d hd' ↦ ?_⟩
  exact hg.meets_dense d (trans hd hd') (hD d hd')

end TopologyByExample.Forcing.CoherentTree
