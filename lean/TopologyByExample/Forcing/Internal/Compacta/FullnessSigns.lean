/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.TightSequential
public import TopologyByExample.Forcing.Internal.Compacta.FarNormal
public import TopologyByExample.Forcing.Internal.Cube.LargeCompacta
public import TopologyByExample.Forcing.Internal.Compacta.JonesTight
import TopologyByExample.Forcing.CompactChains.Result

/-!
# Simultaneous topological signs from the paired iteration

In the final model the two principles on far relations hold together with GCH.
Here they give A and B, while the strict power gap implies J and T and refutes V.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

open InternalCube

/-- Five assertions in a single model of the free-sequence and fullness principles. -/
theorem fullness_signs {M : Set ZFSet.{u}} [TransitiveModel M]
    (hs : SplittingFarHasFreeSequenceIn M) (hf : SeqCompactPointsFullIn M)
    (hp : ¬ PowerAleph1EqContinuumIn M) :
    A M ∧ B M ∧ J M ∧ T M ∧ ¬ V M :=
  ⟨A_of_freeSequences_of_fullness hs hf, B_of_freeSequences_of_large_power hs hp,
    J_of_large_power hp, T_of_large_power hp, not_V_of_large_power hp⟩

/-- One countable transitive model realizing these signs. -/
theorem exists_ctm_fullness_signs :
    ∃ M : CTM.{u}, A M.carrier ∧ B M.carrier ∧
      J M.carrier ∧ T M.carrier ∧ ¬ V M.carrier := by
  obtain ⟨M, hg, -, hs, hf⟩ :=
    UniverseProfile.exists_gch_splittingFarHasFreeSequenceIn_seqCompactPointsFullIn.{u}
  exact ⟨M, fullness_signs hs hf (chIn_implies_not_powerAleph1EqContinuumIn
    (gchIn_implies_chIn hg))⟩

end TopologyByExample.Forcing.Internal
