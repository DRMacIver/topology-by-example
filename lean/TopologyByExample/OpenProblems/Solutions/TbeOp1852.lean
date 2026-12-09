/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1852.Product

/-!
# The Scott space of a product of two Scott well-filtered dcpos is well-filtered

Problem TBE-OP-1852 (Xu and Zhao, *Some open problems on well-filtered spaces and sober
spaces*, Topology Appl. 301 (2021), Question 4.7) asks whether, for dcpos `P` and `Q`, the
Scott space of the product `P × Q` must be well-filtered. Xu and Zhao state the question for
"well-filtered dcpos"; their Definition 4.1 calls a poset well-filtered when it admits some
well-filtered topology compatible with its order. The formal statement takes the hypotheses
to be that the Scott spaces of `P` and `Q` are well-filtered, as in the neighbouring
Questions 4.6 and 4.9, and as Zhengmao He does when he answers Question 4.7.

Zhengmao He (preprint, *A study for well-filtered spaces*, arXiv:2611.01518, Theorem 3.5)
proves that the Scott space of any product of dcpos with well-filtered Scott spaces is
well-filtered. Section 3 of the preprint was read directly. The binary case is formalized in
`TbeOp1852.Product`. The criterion of Xu, Shen, Xi and Zhao that it relies on (both
directions) is re-proved in `TbeOp1852.Rudin` by the standard argument. The proof does not use
that `P` and `Q` are dcpos.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1852

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- **TBE-OP-1852** (Xu–Zhao, Question 4.7), answered positively: the Scott space of the
product of two dcpos whose Scott spaces are well-filtered is well-filtered (Zhengmao He,
preprint, Theorem 3.5). -/
theorem proved : XuZhaoProductTwoScottWellFilteredDcpos := by
  intro P Q _ _ tP tQ tPQ _ _ hP hQ hPQ hwP hwQ
  have := isScott_of_isScottTopology hP
  have := isScott_of_isScottTopology hQ
  have := isScott_of_isScottTopology hPQ
  exact @isWellFilteredSpace_prod P Q _ _ tP _ tQ _ tPQ _ hwP hwQ

end TopologyByExample.OpenProblems.Solutions.TbeOp1852
