---
name: 'First countability, local compactness and scatteredness'
order: 15
status: lean
lean: TopologyByExample.EscapingTraces.Data.reflection
---
## Statement

Each of [first countability](../../../properties/first-countable.md),
[weak local compactness](../../../properties/weakly-locally-compact.md),
[local compactness](../../../properties/locally-compact.md) and
[scatteredness](../../../properties/scattered.md) holds in $Y$ if and
only if it holds in $X$.

## Proof

*From $X$ to $Y$.* Integers and the points $z_i$ have countable
bases of compact neighbourhoods by [compactness of tails](tail-compact.md).
At $x\in X$ a countable local base from $\mathcal B$ gives one in $Y$
by taking its patches at all cutoffs.

For a compact neighbourhood $K$ of $x$ in $X$ choose
$x\in B\subseteq K$ with $B\in\mathcal B$.
Then $K\cup P(B,k)$ is a [compact neighbourhood](piece.md).
To fit inside a prescribed $P(C,m)$ when $X$ is locally compact,
choose $K\subseteq C$, then $k$ large enough that
$P(B,k)\subseteq P(C,m)$.

For scatteredness, a nonempty subset meeting $\mathbb N$ has
an isolated integer. In a subset disjoint from $\mathbb N$ any
$z_i$ present is isolated by its tail. Otherwise use scatteredness
of $X$.

*From $Y$ to $X$.* First countability and scatteredness pass
to subspaces. Intersecting compact neighbourhoods with the
[closed copy of $X$](embedding.md) gives compact neighbourhoods
there, arbitrarily small when they were arbitrarily small in $Y$. $\blacksquare$
