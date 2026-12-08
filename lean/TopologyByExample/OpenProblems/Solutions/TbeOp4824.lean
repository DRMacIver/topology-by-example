/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.KroneckerUniform
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Oscillation
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Space
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Walks

/-!
# A perfectly normal, non-separable Lindelöf space

Problem TBE-OP-4824 asks for a perfectly normal space that is Lindelöf but not separable. Such a
space exists in ZFC: Moore's L-space, a regular hereditarily Lindelöf non-separable topology on
the countable ordinals. Its points are the countable ordinals `β`, carried into a power of the
circle by `α ↦ (osc α β + 1) • z α` (for `α < β`), where `z` is a `ℤ`-independent family in the
circle and `osc` is Moore's oscillation of a coherent sequence of finite-to-one functions along
the lower trace of walks. Moore's oscillation theorem and Kronecker's theorem make the subspace
hereditarily Lindelöf; regular hereditarily Lindelöf spaces are perfectly normal. See the files
in `TopologyByExample.OpenProblems.Solutions.MooreLSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4824

open TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- **TBE-OP-4824** holds: Moore's L-space is perfectly normal, Lindelöf and not separable. -/
theorem proved :
    TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier04T6AndNotSeparableAndLindelof :=
  have ⟨z, hz⟩ := exists_linearIndependent_omegaOne
  exists_perfectlyNormalSpace_not_separableSpace_lindelofSpace_of z _ hz
    (oscHypothesis_of _ _ coherentFTO_coherentSeq lowerTraceAxioms) uniformKronecker

end TopologyByExample.OpenProblems.Solutions.TbeOp4824
