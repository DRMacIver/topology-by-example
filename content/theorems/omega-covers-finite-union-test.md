---
name: The finite-union test for ω-covers of ω-Lindelöf spaces
kind: general
concerns:
  properties: [omega-lindelof]
status: lean
lean: TopologyByExample.SelectionPrinciples.omegaFiniteUnionTest_of_omegaLindelof
---
## Statement

Suppose $X$ is [ω-Lindelöf](../properties/omega-lindelof.md).
Given an open $\omega$-cover of $X$, there is an open subcover
$\mathcal V$ and a sequence of pairwise disjoint finite subfamilies
$\mathcal B_n\subseteq\mathcal V$ such that for every finite set
$F\subseteq X$ there is some $n$ with
$F\subseteq\bigcup\mathcal B_n$.

## Proof

Take a countable $\omega$-subcover. Place its members in distinct
singleton blocks, leaving any other blocks empty. Every finite set
is covered by the unique member of some block. $\blacksquare$
