/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0375.Space
public import TopologyByExample.OpenProblems.SetTheoreticFlagship

/-!
# TBE-OP-0375: a locally compact linearly Lindelöf space need not be Lindelöf

Arhangel'skii and Buzyakova asked whether every locally compact Hausdorff linearly Lindelöf
space is Lindelöf (`SetTheoreticFlagship.ArhangelskiiBuzyakovaLocallyCompactLinearlyLindelof`).
K. Kunen, *Locally compact linearly Lindelöf spaces*, Comment. Math. Univ. Carolinae 43 (2002),
155–158, answered no in ZFC: removing a suitable point `p` from an inverse limit of spaces of
ultrafilters on the cardinals `ℶ_n`, taken through good ultrafilters, leaves a locally compact
linearly Lindelöf space that is not Lindelöf. We formalize this example as `Space`, with the
changes described in the docstrings of the supporting modules.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

/-- **Kunen (2002).** Not every locally compact Hausdorff linearly Lindelöf space is
Lindelöf. -/
theorem disproved : ¬ SetTheoreticFlagship.ArhangelskiiBuzyakovaLocallyCompactLinearlyLindelof :=
  fun h ↦ not_lindelofSpace (h Space inferInstance inferInstance linearlyLindelofSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp0375
