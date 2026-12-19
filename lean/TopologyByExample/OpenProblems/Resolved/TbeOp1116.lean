/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.Theorems.FrechetJoin
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer070
import TopologyByExample.OpenProblems.Resolved.RecentProgress2Part02

/-!
# The join of two Fréchet–Urysohn Hausdorff group topologies

The row group of TBE-OP-0473 has a square of uncountable tightness.
Use the construction of TBE-OP-1488 with that group on both sides.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1116

open ArhangelskiiTkachenkoGroups1 TbeOp0326 TbeOp0473

/-- TBE-OP-1116. Two Fréchet–Urysohn Hausdorff group topologies on one
group can have a join of uncountable tightness. -/
theorem disproved : ¬ At161JoinFrechetGroupTopologiesFrechet := by
  obtain ⟨d, c, hp, hc⟩ := exists_coloring
  let := (kernelBasis d c).topology
  have : IsTopologicalAddGroup Rows := (kernelBasis d c).isTopologicalAddGroup
  have : T2Space Rows := kernelBasis_t2 d c
  have : FrechetUrysohnSpace Rows := frechet_kernel hp hc
  have hn : ¬CountablyTightSpace (Rows × Rows) :=
    fun h ↦ not_o_tight_square hp (o_tight_of_tight h)
  obtain ⟨G, grp, u, v, gu, tu, fu, gv, tv, fv, hbad⟩ :=
    FrechetJoin.exists_join_of_square hn
  intro h
  have he : joinTopology u v = u ⊓ v := generateFrom_union_isOpen u v
  have hjoin := h G u v gu tu fu gv tv fv
  rw [he] at hjoin
  exact hbad (@tight_of_frechet G (u ⊓ v) hjoin)

end TopologyByExample.OpenProblems.Solutions.TbeOp1116
