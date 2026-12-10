/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Solutions.TbeOp4644.Migrant

/-!
# Countable closed migrant covers of subparacompact spaces

If a finite group acts freely by homeomorphisms on a regular `T₁` subparacompact space `X`, then
`X` is covered by countably many closed sets `F` that are *migrant*: `g • F` misses `F` for every
`g ≠ 1`.

The result is Theorem 2.13 of P. C. von Rosenberg, Countable migrant covers, Topology Proceedings
28 (2004), 283–295 (read), stated there for Hausdorff subparacompact spaces; it answers Problem J5
of Pearl's Topology Proceedings problem list (Balogh–Mashburn–Nyikos). The Lean proof takes a
different route from the paper: instead of passing to the orbit space and using Nagata's
characterization of subparacompactness, it extends discrete closed families step by step until each
orbit lies in the union of one family, and then picks one point of each orbit by a well-order on
the family. This route is the agents' own. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.PearlTopologyProceedings1

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4644

/-- A free action of a finite group by homeomorphisms on a regular `T₁` subparacompact space
admits a countable cover by closed migrant sets. -/
theorem proved : PearlJ05SubparacompactFreeFiniteActionMigrant := by
  intro X G _ _ _ act hreg hT1 hsp h1 hmul hfree
  have := hreg
  have := hT1
  exact exists_countable_closed_migrant_cover act hsp h1 hmul hfree

end TopologyByExample.OpenProblems.Solutions.TbeOp4644
