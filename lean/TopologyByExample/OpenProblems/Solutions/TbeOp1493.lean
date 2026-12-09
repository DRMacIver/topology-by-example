/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1916

/-!
# TBE-OP-1493: first-countable `ω`-narrow regular paratopological groups are separable

We prove `ArhangelskiiTkachenkoGroups1.At341FirstCountableOmegaNarrowRegularParaSeparable`
(Open Problem 3.4.1 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*,
regular case): every first-countable `ω`-narrow regular `T₁` paratopological group is separable.
The answer was known (see `TbeOp1916` for the references: Ravsky, Li–Mou–Wang, and Tkachenko's
2019 report on the book's problems). The argument of `TbeOp1916` uses no separation axiom, so it
applies verbatim.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1493

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- **TBE-OP-1493**: every first-countable `ω`-narrow regular `T₁` paratopological group is
separable. -/
theorem proved : At341FirstCountableOmegaNarrowRegularParaSeparable :=
  fun G _ _ hp _ _ _ hn ↦ TbeOp1916.separableSpace_of_isLeftOmegaNarrow G hp hn

end TopologyByExample.OpenProblems.Solutions.TbeOp1493
