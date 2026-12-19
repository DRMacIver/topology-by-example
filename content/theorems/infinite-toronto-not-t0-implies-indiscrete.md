---
name: Infinite Toronto spaces that fail T₀ are indiscrete
kind: implication
hypotheses: [toronto, ~t0, ~finite]
conclusion: indiscrete
status: lean
lean: TopologyByExample.TorontoSpace.indiscrete_of_not_t0
---
## Statement

Every [infinite](../properties/finite.md) [Toronto](../properties/toronto.md)
space that fails [T₀](../properties/t0.md) is
[indiscrete](../properties/indiscrete.md). Conversely,
[every indiscrete space is Toronto](indiscrete-implies-toronto.md).

## Proof

Let $X$ be such a space and put $\kappa=|X|$. Form a graph by joining
distinct points that are topologically indistinguishable. This relation
restricts to subspaces and is preserved by homeomorphisms, so the
[graph argument for Toronto spaces](toronto-not-t1-not-finite-implies-hereditarily-connected.md)
applies.

Let $D$ be the set of vertices incident to an edge. If $|D|<\kappa$,
then $X\setminus D$ has cardinality $\kappa$ and is T₀, contradicting
its being homeomorphic to $X$. Thus $|D|=\kappa$. Every vertex in $D$
has a neighbour in $D$, so the same holds in $X$ and hence in the
graph induced by any subspace of cardinality $\kappa$.

Fix $x\in X$ and let $P$ be its set of neighbours. If $|P|<\kappa$,
then $X\setminus P$ has cardinality $\kappa$, yet $x$ has no neighbour
there. Thus $|P|=\kappa$. All points of $P$ are indistinguishable
from $x$ and hence from one another. The subspace $P$ is therefore
indiscrete and homeomorphic to $X$. $\blacksquare$
