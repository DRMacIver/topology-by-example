/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Torsion
public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes

/-!
# Three obstructions for compact aspherical CW complexes

The universal covering contracts. Consequently the fundamental group is
torsion-free, and a simply connected space in this class is contractible.
In particular its reduced integral homology then vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4972. Asphericity excludes torsion in the fundamental group. -/
theorem tbe_op_4972 :
    ¬CompactConnectedCwComplexesRowMUA2x011NotTorsionFreeFundamentalGroupAndAsH6C95BB := by
  rintro ⟨X, t, ha, hk, _, hc, ht⟩
  exact ht torsionFree

/-- TBE-OP-4981. Simply connected aspherical compact CW complexes contract. -/
theorem tbe_op_4981 :
    ¬CompactConnectedCwComplexesRowMUA3x020NotContractibleAndSimplyConnectedAnH573429 := by
  rintro ⟨X, t, ha, hk, _, hn, hc, hs⟩
  exact hn contractible

/-- TBE-OP-4991. Such a space is also acyclic. -/
theorem tbe_op_4991 :
    ¬CompactConnectedCwComplexesRowMUA3x030SimplyConnectedAndAsphericalAndNotAcyclic := by
  rintro ⟨X, t, hn, ha, hk, _, hc, hs⟩
  have : ContractibleSpace X := contractible
  exact hn CWComplexes.contractible_acyclic

end TopologyByExample.AsphericalCW
