/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

/-!
# TBE-OP-5135: a compact first-countable $T_1$ space that is not locally compact

The statement asks for a compact first-countable $T_1$ space that is not locally compact. The answer
is yes: `RatCofinitePoint` is the rationals with one extra point whose open neighbourhoods are the
cofinite sets containing it. It is $T_1$, compact (an open set containing the extra point has finite
complement) and second countable. It is not even core-compact: core-compactness would pass to the
open subspace of rationals, which would then be locally compact since it is Hausdorff. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5135

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5135: there is a compact first-countable $T_1$ space that is not locally compact. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x017T1AndCompactAndNotLocallyCompactAndFirHDAE1EB :=
  ⟨RatCofinitePoint, inferInstance, inferInstance, inferInstance,
    RatCofinitePoint.not_locallyCompactSpace, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5135
