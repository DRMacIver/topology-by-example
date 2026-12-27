/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsLight
public import TopologyByExample.Spaces.TaggedRowsPrinciple
public import TopologyByExample.Spaces.OrdinalTailSecond
public import TopologyByExample.Spaces.OrdinalTailOrdinals

/-!
# Tagged rows at weight ℵ₂

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

open PLotsSpace

theorem below_limit : #OmegaTwo < aleph Ordinal.omega0 := by
  rw [OrdinalTail.second_size, succ_aleph, one_add_one_eq_two, aleph_lt_aleph]
  simp

theorem example_obstruction (h : Principle) :
    ∃ D : Type, ∃ A : Data OmegaTwo D,
      RFactorizableGroup A.Space ∧ Light A.Space #OmegaTwo ∧
        #OmegaTwo < Cardinals.networkWeight A.Space := by
  obtain ⟨D, hd, ⟨A⟩⟩ := h
  exact ⟨D, A, A.obstruction OrdinalTail.long_second hd⟩

end TopologyByExample.TaggedRows
