---
name: Pseudocompact real topological vector spaces are indiscrete
kind: implication
hypotheses: [pseudocompact, real-tvs-topology]
conclusion: indiscrete
status: lean
lean: TopologyByExample.RealVectorTopologySpace.indiscrete_of_pseudocompact
---
## Statement

A [pseudocompact](../properties/pseudocompact.md)
[real topological vector space](../properties/real-tvs-topology.md)
is [indiscrete](../properties/indiscrete.md).

## Proof

The [additive group](real-tvs-topology-implies-admits-topological-group-structure.md)
is [completely regular](admits-group-implies-completely-regular.md),
so the space is [feebly compact](completely-regular-pseudocompact-implies-feebly-compact.md).

If zero has a proper neighbourhood, it has a proper closed
neighbourhood $C$ by regularity. For $n\in\mathbb N$ the sets
$$
U_n=\{x:x/(n+1)\notin C\}
$$
are open and nonempty, since division by $n+1$ is a homeomorphism.

For each $y$, continuity of scalar multiplication at $(0,y)$ gives
a neighbourhood $V$ of $y$ with $tV\subseteq C$ for all sufficiently
small $|t|$. Thus $V$ misses $U_n$ for all sufficiently large $n$,
contrary to feeble compactness. Hence the only neighbourhood of
zero is the whole space, and translations give the same conclusion
at every point. $\blacksquare$
