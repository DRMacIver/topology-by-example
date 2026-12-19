---
name: Rothberger strategies on subspaces of a Toronto space of cardinality $\aleph_1$
kind: general
concerns: {properties: [toronto, cardinality-aleph-one, has-isolated-point, strategically-rothberger]}
status: lean
lean: TopologyByExample.TorontoCovers.subspace_strategicallyRothberger
---
## Statement

Let $X$ be a [Toronto space](../properties/toronto.md) of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) without
[isolated points](../properties/has-isolated-point.md).
Every subspace of $X$ is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

Each countable subspace admits a
[Markov strategy](countable-implies-markov-rothberger.md), which
[also wins with full information](markov-rothberger-implies-strategically-rothberger.md).
Each uncountable subspace has cardinality $\aleph_1$ and is therefore
homeomorphic to $X$. Transport the
[winning strategy on $X$](toronto-aleph-one-no-isolated-strategically-rothberger.md)
along such a homeomorphism. $\blacksquare$
