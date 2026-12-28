---
name: Lindelöf Σ-spaces in which every subset is $G_\delta$ have a countable network
kind: implication
hypotheses: [every-subset-gdelta, lindelof-sigma]
conclusion: countable-network
status: lean
lean: TopologyByExample.EverySubsetGDelta.countableNetwork
---
## Statement

Every [Lindelöf Σ-space](../properties/lindelof-sigma.md) in which
[every subset is $G_\delta$](../properties/every-subset-gdelta.md)
has a [countable network](../properties/countable-network.md).

## Proof

The space $X$ is [$T_1$](every-subset-gdelta-implies-t1.md), and
[every compact subset is countable](every-subset-gdelta-implies-compact-sets-countable.md).
Hence $X$ has [cardinality at most the continuum](lindelof-sigma-t1-compact-sets-countable-imply-cardinality-at-most-c.md).
Choose an injection $f:X\to\mathcal P(\mathbb N)$.

For each $n$, write both $\{x:n\in f(x)\}$ and its complement as
countable unions of closed sets. The closed sets in these unions
form a countable family $\mathcal S$. Given distinct points $x,y$,
choose a coordinate where their codes differ. One of the closed
sets for that coordinate contains $x$ and misses $y$.

The [separating family criterion](lindelof-sigma-separating-family.md)
now gives a network by intersecting members of a countable family
with finite intersections from $\mathcal S$. There are only countably
many such choices. $\blacksquare$
