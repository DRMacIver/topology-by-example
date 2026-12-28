/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.LexOmegaOneRatLowerSets

/-!
# A hereditarily separable homogeneous space which is not Lindelöf

The lexicographic product of `ω₁` and the rational numbers, with the initial segments as open sets,
is homogeneous and hereditarily separable. Its open cover by the bounded initial segments has no
countable subcover, because countable sets of points are bounded.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.RayTopology

open LexOmegaOneRatLowerSets

/-- A countable family of bounded initial segments does not cover the space. -/
theorem not_lindelofSpace : ¬ LindelofSpace Space := by
  intro h
  obtain ⟨T, hT, hTc⟩ := h.isLindelof_univ.elim_countable_subcover (fun x : Space ↦ Iic x)
    (fun x ↦ Topology.IsLowerSet.isOpen_iff_isLowerSet.2 (IsLowerSet.Iic x))
    fun x _ ↦ mem_iUnion.2 ⟨x, mem_Iic.2 le_rfl⟩
  obtain ⟨x, hx⟩ := exists_gt_of_countable hT
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hTc (mem_univ x))
  exact (hx y hy).not_ge hxy

/-- TBE-OP-9561: a hereditarily separable homogeneous space which is not Lindelöf. -/
theorem op9561 : FrontierMined.Curated100Frontier9561 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_lindelofSpace⟩

end TopologyByExample.OpenProblems.Resolved.RayTopology
