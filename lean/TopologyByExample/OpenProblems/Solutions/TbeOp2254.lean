/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CSigma.ProductClosure

/-!
# A product of two `C_σ`-determined dcpos need not be `C_σ`-determined

Problem TBE-OP-2254 (Zhao, *Directed complete posets determined by Scott closed set lattices and
related work*, Questions Answers Gen. Topology 40(2) (2022), Problem 8) asks whether the product
`P × Q` of two `C_σ`-determined dcpos is `C_σ`-determined. Chen and He (*Cσ-unique dcpos:
intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint, Theorem 5.12)
answer no, and this file formalizes their counterexample:

* `KDcpo` (finite-support profiles `ℕ → ℕ∞`) and `UnitIoc` (the chain `(0, 1]`) are
  `C_σ`-determined (`Factors`);
* the retained subset `P×` of `K × (0, 1]` (`ProductRows`) is a sub-dcpo with directed lifting
  and dense markers (`ProductClosure`), so by Chen–He's Proposition 3.4 (`Restriction`) it is a
  dcpo whose Scott-closed-set lattice is isomorphic to that of `K × (0, 1]`;
* `K × (0, 1]` has a greatest element and `P×` has none, so they are not order-isomorphic.

Chen–He also prove that `K × (0, 1]` is sober; this is not needed for the statement and is not
formalized here. Chen–He call these dcpos *`C_σ`-unique*; the definition is the same.

The departures from the paper are listed in the docstrings of the imported files. The main one:
that `K` and `(0, 1]` are `C_σ`-determined is proved by a short direct argument
(`isCSigmaDetermined_of_lowerClosure`) that is not in the paper; for `K` Chen–He instead appeal to
results of He, Lyu, Chen and Kou on the two-element reflection, and for `(0, 1]` to a result of
Zhao and Xu on continuous dcpos, neither of which was read. The others are cofinal classes in
place of increasing sequences, an inductive retained set in place of stages, and `ℕ`-indexing in
place of positive integers. The arXiv version (v1) of Chen–He, an unrefereed preprint, and
Problem 8 of Zhao's survey were read directly.

## Main results

* `disproved`: the negation of the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2254

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.CSigma
open TopologyByExample.OpenProblems.Solutions.CSigma.Product

/-- **TBE-OP-2254** fails: `K` and `(0, 1]` are `C_σ`-determined dcpos, but their product is not,
since its Scott-closed-set lattice is isomorphic to that of the retained set `P×`, which has no
greatest element. -/
theorem disproved : ¬ QagtPartQ3.ZhaoProductOfCSigmaDeterminedDcpos := by
  intro h
  have hX := h KDcpo UnitIoc KDcpo.isCSigmaDetermined UnitIoc.isCSigmaDetermined
  obtain ⟨hdcpo, hiso⟩ := isDcpo_and_areScottClosedIso isDcpo_X isTwoEquable_PSet
  exact not_arePosetIso_of_top le_topX exists_not_le_PSet (hX.2 PSet hdcpo hiso)

end TopologyByExample.OpenProblems.Solutions.TbeOp2254
