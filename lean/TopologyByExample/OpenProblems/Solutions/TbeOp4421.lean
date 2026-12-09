/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.RFactorizable.Factorization

/-!
# Quotients of `ℝ₃`-factorizable paratopological groups

Problem TBE-OP-4421 (Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*,
Open Problem 8.4.5 for `i = 3`) asks whether a regular T₁ paratopological group `H` which is the
image of an `ℝ₃`-factorizable paratopological group `G` under a continuous open surjective
homomorphism must itself be `ℝ₃`-factorizable. The answer is yes.

By a theorem of Xie, Lin and Tkachenko, `ℝ₃`-factorizability coincides with factorizability
through second-countable paratopological groups with no separation axiom. That weaker property
passes to quotients, by a theorem of Peng and Zhang. Both are proved in
`TopologyByExample.OpenProblems.Solutions.RFactorizable.Factorization`; the separation axiom on
`H` is not needed.

## Main results

* `proved`: the affirmative answer.

The question is answered in the literature: Tkachenko's 2019 report on the open problems of the
book (Questions Answers Gen. Topology 37, item 51) records the affirmative answer (for `i = 3`
already from a result of Xie, Lin and Tkachenko on Tychonoff groups, since regular
paratopological groups are Tychonoff), and Xie and Yan (arXiv:1905.09577) state both theorems
used here. Those two sources were read directly;
the papers of Xie, Lin and Tkachenko (2013) and of Peng and Zhang (2019) were not obtained.

The route formalized here differs from the one in Xie and Yan's paper, which goes through total
`ω`-narrowness and `ω`-quasi-uniform continuity: a factorization is pushed on to the `T₀`
quotient of the semiregularization, using Ravsky's theorem that the semiregularization of a
paratopological group is a regular paratopological group (proved directly here, without
consulting Ravsky's paper), and for quotients the second-countable group is divided by the image
of the kernel.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4421

/-- **TBE-OP-4421.** Every regular T₁ quotient paratopological group of an `ℝ₃`-factorizable
paratopological group is `ℝ₃`-factorizable. -/
theorem proved : QuotientRThreeFactorizableParatopologicalGroup := by
  intro G H _ _ _ _ q _ hG _ _ _ hq hqo hqs
  exact RFactorizable.IsRThreeFactorizableParatop.of_isQuotientMap hG q
    (hqo.isQuotientMap hq hqs)

end TopologyByExample.OpenProblems.Solutions.TbeOp4421
