/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E1Witnesses
public import TopologyByExample.Theorems.Katetov

/-!
# TBE-OP-5198: a first countable, σ-compact, zero-dimensional space that is not completely normal

We prove that some space is first countable, σ-compact and zero-dimensional but not completely
normal. The witness is the product of the Alexandroff duplicate of the Cantor set (compact
Hausdorff, first countable, zero-dimensional, and not separable since it fails the countable chain
condition) with the Cantor space `ℕ → Bool`. The product is a compact, first countable,
zero-dimensional space. The duplicate is not perfectly normal (a Lindelöf perfectly normal space is
hereditarily Lindelöf and so has the countable chain condition), and the Cantor space has a
nontrivial convergent sequence, so by Katětov's theorem on completely normal products the product is
not completely normal. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5198

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5198 holds: the product of the Alexandroff duplicate of the Cantor set with the Cantor
space is first countable, σ-compact and zero-dimensional but not completely normal. -/
theorem proved :
    OtherPropertiesRowMUA4x061NotCompletelyNormalAndZeroDimensionalAndFirstCoH34F989 := by
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  exact ⟨AlexandroffDuplicateCantor.Space × (ℕ → Bool), inferInstance,
    not_completelyNormalSpace_prod alexandroffDuplicateCantor_not_perfectlyNormalSpace
      tendsto_indicator_singleton indicator_singleton_ne,
    inferInstance, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5198
