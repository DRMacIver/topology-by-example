/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeterminingCoverFirst
public import Mathlib.Topology.Algebra.Group.Defs
public import Mathlib.Topology.Metrizable.Basic
import TopologyByExample.Theorems.TriageBatch7Theorems

/-!
# A-space topological groups with a determining cover

Under a point-countable determining cover by first-countable spaces,
Michael's condition characterizes metrizability for Hausdorff groups.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeterminingCover

namespace Cover

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]

theorem iff_metrizable (c : Cover G) (h : ∀ P ∈ c.family, FirstCountableTopology P) :
    ASpace G ↔ MetrizableSpace G := by
  rw [c.iff_first h]
  refine ⟨fun hf ↦ ?_, fun hm ↦ inferInstance⟩
  have : AdmitsTopologicalGroupStructure G := ⟨⟨inferInstance, inferInstance⟩⟩
  exact firstCountable_t0_admitsGroup_metrizable

end Cover

end TopologyByExample.DeterminingCover
