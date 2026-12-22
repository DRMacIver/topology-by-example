/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Axioms.Independence.Diamond
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008
import all TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2

/-!
# A countably tight hereditarily normal compactum with no point of countable character

The partial stalk duplicate of the Fedorchuk kernel under diamond has no Gδ points.
In a T₁ space a countable local base of open sets isolates its point by intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CompactNoCountableCharacter

open FedorchukZdStalkDupPart OrdinalCombinatorics PearlTopologyProceedings2

/-- TBE-OP-0601 fails under diamond. -/
public theorem not_op0601 (h : Diamond) :
    ¬ RudinA9CompactHereditarilyNormalCountablyTightFirstCountablePoint := by
  intro hp
  obtain ⟨x, hx⟩ := hp (Space h) nonempty compactSpace completelyNormalSpace t2Space
    countablyTightSpace
  have := TbeOp4634.topCharacterAt_le_aleph0_iff.mp hx
  obtain ⟨U, hu, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  obtain ⟨y, hy, hyU⟩ := noGDeltaPoints x U fun n ↦ (hu n).symm
  have hxy : ({y} : Set (Space h))ᶜ ∈ 𝓝 x := isClosed_singleton.isOpen_compl.mem_nhds hy.symm
  obtain ⟨n, -, hn⟩ := hb.toHasBasis.mem_iff.mp hxy
  exact hn (mem_iInter.mp hyU n) rfl

end TopologyByExample.OpenProblems.Solutions.CompactNoCountableCharacter
