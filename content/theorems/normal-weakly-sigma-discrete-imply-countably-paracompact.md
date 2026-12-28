---
name: 'Normal weakly $\sigma$-discrete spaces are countably paracompact'
kind: implication
hypotheses: [normal, weakly-sigma-discrete]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.countablyParacompact
---
## Statement

Every [normal](../properties/normal.md)
[weakly $\sigma$-discrete](../properties/weakly-sigma-discrete.md) space
is [countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $(D_n)_{n\in\mathbb N}$ be a discrete cover with closed initial
segments $F_n=\bigcup_{i<n}D_i$. Each point of $F_{k+1}\setminus F_k$
is isolated in $F_{k+1}$. Indeed, intersect a neighbourhood isolating
the point in $D_k$ with the complement of $F_k$. Thus each
Cantor–Bendixson derivative of $F_n$ removes at least the last
remaining layer, and the $n$th derivative is empty.

Each $F_n$ is closed and hence normal, so it is
[countably paracompact by finite rank](normal-finite-cantor-bendixson-rank-implies-countably-paracompact.md).
In particular the $F_n$ are countably metacompact, and
[so is their union](countably-metacompact-countable-closed-cover.md).
[Normality now gives countable paracompactness](normal-countably-metacompact-implies-countably-paracompact.md).
$\blacksquare$
