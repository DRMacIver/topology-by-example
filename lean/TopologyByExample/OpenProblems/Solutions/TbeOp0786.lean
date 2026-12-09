/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1349

/-!
# TBE-OP-0786: a scattered compactum with no continuous mean

We disprove `Opit2Ch57To70.LvivScatteredCompactContinuousMean`: not every scattered compact
Hausdorff space carries a continuous commutative idempotent operation. A continuous operation is
continuous in each variable, so this follows from
`TopologyByExample.OpenProblems.Solutions.TbeOp1349.disproved` (the one-point compactification of
the Franklin–Rajagopalan space has no separately continuous mean), a result of Banakh, Bonnet and
Kubiś (*Means on scattered compacta*, Topol. Algebra Appl. 2 (2014), Corollary 1).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0786

/-- **Not every scattered compact Hausdorff space has a continuous mean.** -/
theorem disproved : ¬Opit2Ch57To70.LvivScatteredCompactContinuousMean := fun h ↦
  TbeOp1349.disproved fun X _ hc ht hs ↦
    let ⟨m, hm, hid, hcomm⟩ := h X hc ht hs
    ⟨m, fun x ↦ hm.comp (Continuous.prodMk_right x), hid, hcomm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0786
