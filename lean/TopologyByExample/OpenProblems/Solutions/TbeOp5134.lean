/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

/-!
# TBE-OP-5134: a compact first-countable $T_1$ space that is not core-compact

The statement asks for a compact first-countable $T_1$ space that is not core-compact. The answer is
yes: `RatCofinitePoint` is the rationals with one extra point whose open neighbourhoods are the
cofinite sets containing it. It is $T_1$, compact (an open set containing the extra point has finite
complement) and second countable. The rationals form an open subspace whose open sets are open in
the whole space, so core-compactness of the whole space would make the rationals core-compact, hence
locally compact since they are Hausdorff, which they are not. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5134

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5134: there is a compact first-countable $T_1$ space that is not core-compact. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x016T1AndNotCoreCompactAndCompactAndFirstCH27F3F3 :=
  ⟨RatCofinitePoint, inferInstance, inferInstance, RatCofinitePoint.not_coreCompactSpace,
    inferInstance, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5134
