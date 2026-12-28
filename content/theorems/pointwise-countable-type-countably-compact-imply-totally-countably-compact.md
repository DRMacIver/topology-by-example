---
name: Countably compact spaces of pointwise countable type are totally countably compact
kind: implication
hypotheses: [pointwise-countable-type, countably-compact]
conclusion: totally-countably-compact
status: lean
lean: TopologyByExample.PointwiseCountableType.totallyCountablyCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md) space
[of pointwise countable type](../properties/pointwise-countable-type.md)
is [totally countably compact](../properties/totally-countably-compact.md).

## Proof

A sequence $(x_n)$ has a cluster point $x$. Choose a compact set $K$
containing $x$ with a decreasing countable outer base $(B_n)$ of open
sets. For each $n$ there is $j_n\ge n$ with $x_{j_n}\in B_n$.

The set $K\cup\{x_{j_n}:n\in\mathbb N\}$ is compact. Given an open
cover, finitely many members cover $K$. Their union contains some
$B_m$, so only the finitely many terms with $n<m$ may still require
covering. This compact set contains $x_j$ for infinitely many indices
$j$. $\blacksquare$
