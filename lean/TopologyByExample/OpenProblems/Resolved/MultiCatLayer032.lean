/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

import Mathlib.SetTheory.Cardinal.Order
import Mathlib.Topology.Algebra.Group.Defs
import Mathlib.Topology.GDelta.Basic
import Mathlib.Topology.Separation.Regular
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer031

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer032`

DAG-level domain-clustered bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1530.lean
section _Consolidated_001

/-!
# A zero-dimensional group of countable cellularity need not be strongly zero-dimensional

Arhangel'skii and Tkachenko (*Topological Groups and Related Structures*, 2008, Open Problem
8.8.4) ask whether every zero-dimensional (`ind G = 0`) Hausdorff topological group of countable
cellularity is strongly zero-dimensional. We disprove
`ArhangelskiiTkachenkoGroups2.ZeroDimCountableCellularityGroupStronglyZeroDim` with the library's
version of O. Sipacheva's group `G₁ × H`, built over Wage's spaces: it is separable (so of
countable cellularity) and nonarchimedean (so `ind = 0`), and it retracts onto a product of two
spaces that is not strongly zero-dimensional.

**No published source recording this answer was found.** The argument is our own (written by
AI agents), assembled from known ingredients: Wage's space, Sipacheva's free Boolean group
construction and her retraction of `G₁ × H` onto `C₁ × S₂`, and the standard facts that a
separable space has countable cellularity, that a nonarchimedean group has a base of clopen
sets, and that strong zero-dimensionality passes to retracts. It is not claimed to be new: the
answer may well be known or folklore, and the argument has not been checked by a human. The
search covered Sipacheva's and Reznichenko's recent preprints on these groups and Tkachenko's
2023 paper on countably cellular groups; none of them states that a group of this kind is
separable or applies it to this problem. The group formalized here differs from Sipacheva's
published one in its first factor's underlying space (Wage's refined Cantor space instead of the
space of Charalambous's book); according to Lipin, Reznichenko and Sipacheva (arXiv:2509.05105,
Section 6) Sipacheva's published group has cellularity `2^ω`, so the separability is a property
of the Wage-based variant (`Dimension.Wage.separableSpace_refined`). The answer is consistent
with Shakhmatov's theorem that zero-dimensional `ℝ`-factorizable groups are strongly
zero-dimensional, since this group is not `ℝ`-factorizable.

## References

* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878 (v2,
  2025).
* M. Wage, *The dimension of product spaces*, Proc. Natl. Acad. Sci. USA 75 (1978), 4671–4672,
  Example 1.
* A. Lipin, E. Reznichenko, O. Sipacheva, *`R_{ω₁}`-factorizable spaces and groups*,
  arXiv:2509.05105 (2025, preprint), Section 6.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1530

/-- A zero-dimensional Hausdorff group of countable cellularity need not be strongly
zero-dimensional. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups2.ZeroDimCountableCellularityGroupStronglyZeroDim := by
  intro h
  obtain ⟨G, _, _, hG, hG2, -, hc, hind, hszd⟩ := Dimension.exists_separable_ind_zero_not_szd
  exact hszd (h G hG hG2 hc hind)

end TopologyByExample.OpenProblems.Solutions.TbeOp1530

end

end _Consolidated_001

-- Source: TbeOp2851.lean
section _Consolidated_002

/-!
# Compact Gδ subsets of regular paratopological groups

A regular T₁ space is Hausdorff, so the dyadicity result for Hausdorff
paratopological groups applies to the regular case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2851

/-- TBE-OP-2851 follows from the Hausdorff case of TBE-OP-1495. -/
public theorem proved : RecentProgress2.ArhangelskiiCompactGDeltaInParatopologicalGroupDyadic :=
  fun G _ _ K hG _ _ hK hGδ ↦ TbeOp1495.proved G K hG inferInstance hK hGδ

end TopologyByExample.OpenProblems.Solutions.TbeOp2851

end _Consolidated_002
