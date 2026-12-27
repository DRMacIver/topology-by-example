/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinZero
public import TopologyByExample.Spaces.IncidentTwinAdjust

/-!
# Clopen neighbourhoods of old points

The projection of each old basic neighbourhood has countable
closure, as it lies in a compact countable projected patch.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology TopologicalSpace TwinPatches Space

variable (G : Graph)

theorem cut_countable (x : G.base.Space) (k : ℕ) :
    (G.common (G.base.cut x k)).Countable := by
  have hc := (G.base.system.sheet_compact x.val.val).image G.base.system.continuous_code
  have hs := (G.base.system.sheet_countable x.val.val).image G.base.system.code
  apply hs.mono
  refine inter_subset_left.trans (closure_minimal ?_ hc.isClosed)
  rintro _ ⟨y, hy, rfl⟩
  exact ⟨y.val, hy.1, rfl⟩

theorem clopen_basis : ZeroDimensionalSpace G.Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) ?_
  intro x U hx hu
  cases x with
  | node e i => exact ⟨_, ⟨isClosed_singleton, G.node_open e i⟩,
      mem_singleton _, singleton_subset_iff.mpr hx⟩
  | old x =>
    obtain ⟨k, _, hk⟩ := (G.base.cut_basis x).mem_iff.mp
      ((G.open_iff.mp hu).1.mem_nhds hx)
    obtain ⟨V, hv, he, -, hh⟩ := G.constrained (G.base.cut_clopen x k) (G.cut_countable x k)
      isClosed_empty hu.isClosed_compl (by simp) (by simp)
      (by rw [preimage_compl]; exact compl_subset_compl.mpr hk)
    refine ⟨V, hv, ?_, compl_subset_compl.mp hh⟩
    exact (show x ∈ old ⁻¹' V from he.symm ▸ G.base.cut_mem _ _)

theorem tychonoff : T35Space G.Space := by
  have := G.clopen_basis
  infer_instance

end TopologyByExample.IncidentTwins.Graph
