/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CofiniteTopologyHomogeneous
import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A homogeneous separable space of weight above the continuum (TBE-OP-10854)

The cofinite topology on a set `X` of cardinality `2 ^ 𝔠` (we take `X = Set ℝ`) is the witness.

* Every permutation of `X` is a homeomorphism, so the space is homogeneous.
* Every countably infinite subset is dense, so the space is separable.
* If `B` is a base, then for every point `x` and any other point `y` some member of `B` contains
  `y` and misses `x`; that member is nonempty, so its complement is finite and contains `x`. Hence
  `X` is the union of the finite complements of the nonempty members of `B`, and
  `#X ≤ #B * ℵ₀`. Since `#X = 2 ^ 𝔠 > 𝔠`, no base has cardinality at most `𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10854

/-- The cofinite topology on `Set ℝ` does not have weight at most the continuum. -/
theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum (CofiniteTopology (Set ℝ)) := by
  rintro ⟨B, hB, hcard⟩
  have : Nontrivial (CofiniteTopology (Set ℝ)) :=
    (CofiniteTopology.of (X := Set ℝ)).symm.nontrivial
  have h1 : #(Set ℝ) ≤ 𝔠 := (mk_congr CofiniteTopology.of).le.trans <|
    (CofiniteTopology.mk_le_mul_aleph0 hB).trans
      ((mul_le_mul' hcard le_rfl).trans continuum_mul_aleph0.le)
  rw [mk_set, mk_real] at h1
  exact (cantor 𝔠).not_ge h1

/-- `TBE-OP-10854`: there is a homogeneous separable space whose weight exceeds `𝔠`. -/
theorem curated100Frontier10854 :
    OpenProblems.FrontierMined.Curated100Frontier10854 :=
  ⟨CofiniteTopology (Set ℝ), inferInstance, CofiniteTopology.homogeneousSpace,
    CofiniteTopology.separableSpace, not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10854
