---
name: Second countable one-point compactifications of locally compact Hausdorff spaces
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.t2, ~arg1.locally-compact, ~arg1.second-countable, result.second-countable]
status: lean
lean: TopologyByExample.PolishSpaces.secondCountableTopology_onePoint_of_locallyCompact
lean_proof: "fun _ _ _ ↦ TopologyByExample.PolishSpaces.secondCountableTopology_onePoint_of_locallyCompact"
---
## Statement

Let $X$ be a [locally compact](../properties/locally-compact.md) [Hausdorff](../properties/t2.md)
space. If $X$ is [second countable](../properties/second-countable.md), so is its [one-point
compactification](../operators/one-point-compactification.md) $X^*$.

## Proof

Let $\mathcal B$ be a countable base of $X$. Every point of $X$ has a base of compact, and hence
closed, neighbourhoods. So the members of $\mathcal B$ with compact closure still form a base, and
we may assume that all members of $\mathcal B$ have compact closure. A neighbourhood of $\infty$
contains $X^*\setminus K$ for some compact $K\subseteq X$. Finitely many members $B_1,\ldots,B_n$ of
$\mathcal B$ cover $K$, and
$$
X^*\setminus(\overline{B_1}\cup\cdots\cup\overline{B_n})
$$
is an open neighbourhood of $\infty$ contained in $X^*\setminus K$. The members of $\mathcal B$
together with all sets of this form are a countable base of $X^*$. $\blacksquare$
