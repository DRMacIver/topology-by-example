/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.Spaces.SigmaProduct.Extent
public import Mathlib.Topology.Instances.ZMod

/-!
# TBE-OP-1141: a non-Lindelöf `ℝ`-factorizable group of countable extent in ZFC

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), Open Problem
8.1.5, p. 526, asks whether there exists in ZFC a (normal) `ℝ`-factorizable topological group of
countable extent which fails to be Lindelöf. This file answers the version without normality;
TBE-OP-1522 is the normal version. The formalized statement follows the printed wording, which was
checked against the book.

For the question as printed the answer is yes, and it is elementary: any countably compact
non-compact Hausdorff group qualifies, since such a group has countable extent, is not Lindelöf,
and is `ℝ`-factorizable (countably compact groups are precompact, and precompact groups are
`ℝ`-factorizable by Corollary 8.1.17 of the book). The witness here is the Σ-product of
uncountably many copies of the two-element group, the countably supported elements of `{0, 1}^ℝ`;
its `ℝ`-factorizability follows from the countable factorization of continuous real functions
(`SigmaProduct.rFactorizableGroup`). The Remark
printed after the problem cites a normal, countably compact, hereditarily separable, non-compact
group constructed by Hajnal and Juhász under CH; the printed question does not ask for hereditary
separability.

The example and the argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.SigmaProduct
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1141

/-- The two-element discrete group. -/
abbrev Two := Multiplicative (ZMod 2)

instance : Nontrivial Two := inferInstanceAs (Nontrivial (ZMod 2))

/-- The real line is uncountable. -/
theorem not_countable_real : ¬ Countable ℝ := fun h =>
  Cardinal.not_countable_real (Set.countable_univ_iff.2 h)

/-- **TBE-OP-1141.** There is, in ZFC, an `ℝ`-factorizable Hausdorff topological group of
countable extent that is not Lindelöf: the countably supported elements of `{0, 1}^ℝ`. -/
theorem proved : RFactorizableCountableExtentNonLindelofZFC :=
  ⟨sigmaProduct ℝ Two, inferInstance, inferInstance, inferInstance, inferInstance,
    rFactorizableGroup, topExtent_le, not_lindelofSpace not_countable_real⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1141
