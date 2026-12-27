/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace

/-!
# Separability of countable ℓᵖ sums

Finite partial sums of coordinate inclusions have separable range and
together are dense for every finite exponent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped ENNReal

namespace TopologyByExample.Banach

/-- A countable ℓᵖ sum of separable groups is separable for finite p. -/
theorem separableSpace_lp_sum {ι : Type*} [Countable ι] (E : ι → Type*)
    [∀ i, NormedAddCommGroup (E i)] [∀ i, SeparableSpace (E i)]
    {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ∞) : SeparableSpace (lp E p) := by
  classical
  let f (s : Finset ι) (x : ∀ i, E i) : lp E p := ∑ i ∈ s, lp.single p i (x i)
  have hc (s : Finset ι) : Continuous (f s) :=
    continuous_finsetSum _ fun i _ ↦ (lp.isometry_single i).continuous.comp (continuous_apply i)
  have hs : IsSeparable (⋃ s, range (f s)) := IsSeparable.iUnion fun s ↦
    isSeparable_range (hc s)
  refine isSeparable_univ_iff.mp (hs.closure.mono fun x _ ↦ ?_)
  have ht : Tendsto (fun s ↦ f s x) atTop (𝓝 x) := lp.hasSum_single hp x
  exact mem_closure_of_tendsto ht (Eventually.of_forall fun s ↦ mem_iUnion.mpr
    ⟨s, mem_range_self _⟩)

end TopologyByExample.Banach
