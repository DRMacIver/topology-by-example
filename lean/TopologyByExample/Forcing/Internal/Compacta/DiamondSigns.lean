/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.DiamondCompacta
public import TopologyByExample.Forcing.Internal.Cube.LargeCompacta
public import TopologyByExample.Forcing.Internal.Compacta.JonesTight
public import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.Combinatorics.DiamondCH

/-!
# Six simultaneous topological signs from diamond

The same transitive model supplies all six signs. Hereditary separability,
complete normality, and a sequence without a convergent subsequence come from
one closed subspace. The strict power gap gives J, T, and the failure of V.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

open InternalCube

/-- All six assertions are evaluated in the given model of diamond. -/
theorem diamond_signs {M : Set ZFSet.{u}} [TransitiveModel M] (hd : DiamondIn M) :
    ¬ A M ∧ ¬ B M ∧ ¬ K M ∧ J M ∧ T M ∧ ¬ V M := by
  obtain ⟨_, -, h⟩ := exists_diamond_subspace hd
  have hp := chIn_implies_not_powerAleph1EqContinuumIn (diamondIn_implies_chIn hd)
  exact ⟨h.not_A, h.not_B, h.not_K, J_of_large_power hp,
    T_of_large_power hp, not_V_of_large_power hp⟩

/-- A single countable transitive model realizing these signs. -/
theorem exists_ctm_diamond_signs :
    ∃ M : CTM.{u}, ¬ A M.carrier ∧ ¬ B M.carrier ∧ ¬ K M.carrier ∧
      J M.carrier ∧ T M.carrier ∧ ¬ V M.carrier := by
  obtain ⟨M, hd⟩ := exists_ctm_diamond.{u}
  exact ⟨M, diamond_signs hd⟩

end TopologyByExample.Forcing.Internal
