---
name: Pseudonormal D-spaces with a σ-locally finite network are subparacompact
kind: implication
hypotheses: [pseudonormal, sigma-locally-finite-network, van-douwen-d-space]
conclusion: subparacompact
status: lean
lean: TopologyByExample.ClosedPointRetraction.subparacompact_network
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[D-space](../properties/van-douwen-d-space.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [subparacompact](../properties/subparacompact.md).

## Proof

Let $P$ be the subspace of closed points. Each $x$ has a
[closed specialisation](network-cardinality-d-space-extent.md)
$r(x)\in P\cap\overline{\{x\}}$. If $U$ is open and contains $r(x)$,
pseudonormality separates the singleton $\{r(x)\}$ from the complement
of $U$. Thus there is an open $V$ with
$$r(x)\in V\subseteq\overline V\subseteq U.$$
Then $x\in V$, and $r(y)\in\overline V$ for all $y\in V$.
This proves continuity of $r\colon X\to P$. Restricting the same
neighbourhoods to $P$ shows that $P$ is regular.

The network restricts to a σ-locally finite network on $P$, so
[the regular case](regular-sigma-locally-finite-network-implies-subparacompact.md)
gives subparacompactness of $P$. For an open cover of $X$, take a
sequence of open refinements of its restriction to $P$ attaining order
one at each point. Pull them back along $r$. Each pullback refines
the original cover, since $r(x)\in U$ implies $x\in U$ for open $U$.
An index giving order one at $r(x)$ gives order one at $x$. $\blacksquare$
