/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.Solutions.TbeOp0906

/-!
# TBE-OP-0101: a Hausdorff space with a weak selection need not be weakly orderable

We disprove `SetTheoreticFlagship.VanMillWattelWeakSelection`, the question of van Mill and
Wattel whether every Hausdorff space admitting a continuous weak selection is weakly orderable.
The negative answer is due to M. Hrušák and I. Martínez-Ruiz, *Selections and weak orderability*,
Fund. Math. 203 (2009), Theorem 2.7: a certain Ψ-space of an almost disjoint family on `ℕ` is
Hausdorff (indeed locally compact and separable), has a continuous weak selection, and is not
weakly orderable. That space is formalized in `TbeOp0906`, and this file only applies it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0101

open TopologyByExample.OpenProblems Solutions.TbeOp0906

/-- **TBE-OP-0101** fails: the Hrušák–Martínez-Ruiz Ψ-space is a Hausdorff space with a
continuous weak selection that is not weakly orderable. -/
theorem disproved : ¬ SetTheoreticFlagship.VanMillWattelWeakSelection := fun h ↦
  not_isWeaklyOrderable_counterexample
    (@h _ _ t2Space_counterexample hasWeakSelection_counterexample)

end TopologyByExample.OpenProblems.Solutions.TbeOp0101
