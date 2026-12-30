/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.Tree
public import TopologyByExample.Theorems.ProjectiveTree.Realization

/-!
# Choosing a tree with reflection for a prescribed colour space

Diamond supplies a tree with pair reflection and the continuum
hypothesis. Thus every nonempty colour space of size at most
the continuum can be used in the marker construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveFree

open SuslinLine

open ProjectiveTree
open Cardinal hiding univ

variable {Y : Type} [Nonempty Y]

/-- The tree and schedules for the chosen colour set. -/
def reflecting_data (h : OrdinalCombinatorics.Diamond) (hc : #Y ≤ 𝔠) : Data Y := by
  let T := (exists_reflecting_tree h).choose
  have hm : #T.Node ≤ ℵ₁ := (mk_tree (SouslinDowker.ofBinary T)).le
  have hy := hc.trans_eq h.continuum_hypothesis
  exact ⟨T,(recurring hm).choose,(recurring hm).choose_spec,
    (recurring hy).choose,(recurring hy).choose_spec⟩

/-- The construction uses a tree reflecting pairs. -/
theorem reflecting_data_spec (h : OrdinalCombinatorics.Diamond) (hc : #Y ≤ 𝔠) :
    ReflectsPairs (reflecting_data h hc).tree :=
  (exists_reflecting_tree h).choose_spec

end TopologyByExample.ProjectiveFree
