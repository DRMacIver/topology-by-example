/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Solutions.CoSober.KernelExample

/-!
# The image of a co-sober space under a kernel operator need not be co-sober

Problem TBE-OP-4381 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 9.5) asks whether the image of a co-sober space under a continuous map `k` with
`k ∘ k = k` and `k x` below `x` in the specialization order, with the subspace topology, is
co-sober. Xu, Xu, Ji and Qiu, *Kernel retracts of co-sober spaces* (arXiv:2611.01531, an
unrefereed preprint, read directly), Theorem 8.1, answer no.

Their example adjoins an infinite chain to van Douwen's countable compact `T₁` space in which any
two nonempty open sets meet; the kernel operator collapses the chain onto a point of the seed
space, and its image is a copy of the seed space, which is not co-sober. The construction is
formalized in `CoSober.ChainExt` and instantiated in `CoSober.KernelExample`.

## Main results

* `disproved`: the negation of the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4381

open CoSober CoSober.KernelExample

/-- **TBE-OP-4381** fails: the chain extension of van Douwen's space is co-sober, but the range of
its continuous kernel operator is homeomorphic to van Douwen's space, which is not co-sober. -/
theorem disproved : ¬SpmAndArxivSurveys.XuZhaoKernelImageCoSober := fun h ↦
  ChainExt.not_isCoSoberSpace_range_kernel z₀ not_isCoSoberSpace_Z
    (h Y (ChainExt.kernel z₀) isCoSoberSpace_Y (ChainExt.continuous_kernel z₀)
      (ChainExt.specLe_kernel z₀) (ChainExt.kernel_kernel z₀))

end TopologyByExample.OpenProblems.Solutions.TbeOp4381
