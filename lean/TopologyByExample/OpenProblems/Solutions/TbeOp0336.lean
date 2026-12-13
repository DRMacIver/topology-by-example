/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0336.Nested
public import TopologyByExample.OpenProblems.Solutions.TbeOp0336.Lift
public import TopologyByExample.OpenProblems.Solutions.TbeOp0336.Separate
public import TopologyByExample.OpenProblems.Solutions.TbeOp0336.Descent

/-!
# Heath's negative answers to both parts of Question 2

We adapt Jo W. Heath, *A non-treelike continuum that is not the 2-to-1
image of any continuum*, Proc. Amer. Math. Soc. 124 (1996), 3571–3578,
§2, Lemmas 1–2 and Theorem 1. A crooked degree-two circle map built
from the scalar of TbeOp0502 yields an inverse limit with nested
intersecting subcontinua. A putative two-to-one map would restrict to a
connected preimage with uniformly separated pairs. We directly transport
binary labels over a double turn and descend along the next coordinate,
contradicting connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua TbeOp0502

/-- Heath's inverse limit refutes the proposed characterization. -/
theorem not_two_to_one : ¬ HeathEveryNonTreeLikeIsExactlyTwoToOneImage := by
  intro h
  obtain ⟨v⟩ := exists_scalar
  obtain ⟨X, t, f, hx, hf, h₂⟩ := h (Sol v) (metric v) (not_tree v)
  let := hx.1.2.1
  let := hx.1.2.2.1
  let := hx.2
  let _ := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨K, hK⟩ := reduce (nested v) hf h₂
  obtain ⟨ρ, hr, hg⟩ := separated (nested v) hf h₂ hK
  exact no_separated hf h₂ hK hr hg

/-- A two-fold cover or an exactly two-to-one retraction would in
particular supply an exactly two-to-one continuous map. -/
theorem not_retraction_or_cover : ¬ HeathEveryNonTreeLikeTwoToOneRetractionOrDoubleCover := by
  intro h
  apply not_two_to_one
  intro Y _ hy ht
  obtain ⟨X, t, f, hx, hf, h₂, _⟩ := h Y hy ht
  exact ⟨X, t, f, hx, hf, h₂⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0336
