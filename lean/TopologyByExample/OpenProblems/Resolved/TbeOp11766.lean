/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SourceVariants
import TopologyByExample.OpenProblems.Resolved.Suslinian

/-!
# Separable locally connected Suslinian continua under `MA(ℵ₁)`

TBE-OP-11766, the consistent positive side only: under Martin's axiom at `ℵ₁`, every separable
locally connected Suslinian continuum is hereditarily separable.

This is a restriction of the parent statement TBE-OP-1648
(`TopologyByExample.OpenProblems.Resolved.Suslinian.op1648`), which gives the conclusion for every
separable Suslinian continuum under the same axiom, so local connectedness is not used. The
consistency of the hypothesis is certified by
`TopologyByExample.Forcing.martinAxiomAleph1IndependentOfZFC`. No statement about the
question in ZFC alone, or about a countermodel, is made here.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open TopologicalSpace
open scoped Cardinal
open TopologyByExample TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Resolved.TbeOp11766

/-- TBE-OP-11766 under Martin's axiom at `ℵ₁`. -/
theorem proved (ma : SetTheory.MartinsAxiomKappa ℵ₁) :
    SourceVariants.SeparableLocallyConnectedSuslinianContinuumHereditarilySeparable :=
  fun X _ hX hsep _ => Suslinian.op1648 ma X hX hsep

end TopologyByExample.OpenProblems.Resolved.TbeOp11766
