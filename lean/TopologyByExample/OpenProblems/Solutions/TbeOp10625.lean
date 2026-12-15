/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.HalfDouble

/-!
# A rigid locally arc connected space that is not coherent (TBE-OP-10625)

Doubling the vertex of the component of a vertex of the rigid CW-complex
(`TopologyByExample.NonseparableRigidCW`) on the side of one branch
(`TopologyByExample.HalfDouble`) gives a rigid, locally arc connected space that is not coherent.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.HalfDouble

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10625

open NonseparableRigidCW Cardinal

/-- The vertex `root`, as a point of its component. -/
noncomputable def rootPt : RootComponent := ⟨root, mem_connectedComponent⟩

/-- The trace on the component of the branch at `root` with label `i`. -/
noncomputable def side (i : (cellData.label root).out) : Set RootComponent :=
  Subtype.val ⁻¹' cellData.branch root i

/-- The vertex is not in any of its branches. -/
theorem root_notMem_branch (i : (cellData.label root).out) : root ∉ cellData.branch root i :=
  fun h ↦ cellData.branch_not_closed root i
    (insert_eq_of_mem h ▸ cellData.branch_closed_insert root i)

/-- Each branch meets the component of the vertex. -/
theorem side_nonempty (i : (cellData.label root).out) : (side i).Nonempty := by
  obtain ⟨x, hx, hi⟩ := _root_.mem_closure_iff.mp (cellData.mem_closure_branch root i)
    (connectedComponent root) (cellData.component_clopen root).isOpen mem_connectedComponent
  exact ⟨⟨x, hx⟩, hi⟩

/-- Two distinct branches at the vertex satisfy the hypotheses of the construction. -/
theorem hyp {i j : (cellData.label root).out} (hij : i ≠ j) : Hyp rootPt (side i) where
  isOpenA := (cellData.branch_open root i).preimage continuous_subtypeVal
  notMem := root_notMem_branch i
  isClosedHalf := by
    have : insert rootPt (side i) = Subtype.val ⁻¹' insert root (cellData.branch root i) := by
      ext x
      simp [side, rootPt, Subtype.ext_iff]
    rw [this]
    exact (cellData.branch_closed_insert root i).preimage continuous_subtypeVal
  complNonempty := by
    obtain ⟨x, hx⟩ := side_nonempty j
    refine ⟨x, ?_⟩
    rintro (h | h)
    · subst h
      exact root_notMem_branch j hx
    · exact Set.disjoint_left.mp (cellData.branch_disjoint root hij) h hx
  nonempty := side_nonempty i

/-- Doubling the vertex of the rigid CW component on the side of one branch gives a rigid,
locally arc connected space that is not coherent. -/
theorem curated100Frontier10625 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10625 := by
  have : Uncountable (cellData.label root).out := aleph0_lt_mk_iff.mp (cellData.index_large root)
  obtain ⟨i, j, hij⟩ := exists_pair_ne (cellData.label root).out
  have H := hyp hij
  have := cellData.component_connected root
  have := cellData.component_pathConnected root
  have := cellData.component_locallyInjectivelyPathConnected root
  have : LocallyArcConnectedSpace RootComponent :=
    .of_locallyInjectivelyPathConnectedSpace
  have := cellData.component_rigid root
  exact ⟨Space rootPt (side i), inferInstance, locallyArcConnectedSpace H, rigidSpace H,
    not_coherentSpace H⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10625
