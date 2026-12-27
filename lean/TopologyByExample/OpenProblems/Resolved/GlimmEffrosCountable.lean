/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GlimmEffros.Countable
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# The countable-group case of TBE-OP-0187

In the countable-group case the second alternative always holds. In
fact the reduction to permutation of sequences is continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open TopologyByExample.GlimmEffros

namespace TopologyByExample.OpenProblems.Solutions

open RecentProgress2

/-- The permutation-action alternative in Hjorth's question for countable
acting groups. The target can be taken to be the space of sequences in the
original space. -/
theorem tbeOp0187_countable (G X : Type) [Group G] [TopologicalSpace G] [Countable G]
    [TopologicalSpace X] [PolishSpace X] (act : G → X → X) (ha : IsContinuousAction act) :
    ∃ (Z : Type) (_ : TopologicalSpace Z) (actS : Equiv.Perm ℕ → Z → Z),
      PolishSpace Z ∧
      @IsContinuousAction (Equiv.Perm ℕ) Z _ permNatTop _ actS ∧
      IsBorelReducible (orbitEquiv act) (orbitEquiv actS) := by
  let : MulAction G X := { smul := act, one_smul := ha.2.1, mul_smul := ha.2.2 }
  have : ContinuousSMul G X := ⟨ha.1⟩
  obtain ⟨f, hf, h⟩ := countable_reduction G X
  exact ⟨ℕ → X, inferInstance, permute, inferInstance,
    ⟨continuous_permute, permute_one, permute_mul⟩,
    f, fun U hU _ ho _ _ ↦ ho _ (hU.preimage hf), h⟩

end TopologyByExample.OpenProblems.Solutions
