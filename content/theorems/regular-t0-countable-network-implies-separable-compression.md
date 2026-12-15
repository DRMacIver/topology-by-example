---
name: A space that is regular and is T₀ and has a countable network has a separable metrizable compression
kind: implication
hypotheses:
- regular
- t0
- countable-network
conclusion: separable-compression
status: lean
lean: TopologyByExample.ForbiddenTriples.c7_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c7_1 _ _ inferInstance inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is regular](../properties/regular.md), [is T₀](../properties/t0.md), and [has a countable network](../properties/countable-network.md), then $X$ [has a separable metrizable compression](../properties/separable-compression.md).

## Proof

We construct a continuous injection of $X$ into $[0,1]^{\mathbb{N}}$.

*Functions separating points.* Let $\mathcal{N}$ be a countable network.
Then $X$ is [hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md),
in particular Lindelöf, so regularity gives
[normality](regular-lindelof-implies-normal.md). For each ordered pair
$M,N\in\mathcal{N}$ with disjoint closures, use
[Urysohn's lemma](urysohns-lemma.md) to choose a continuous function
$X\to[0,1]$ equal to $0$ on $\overline{M}$ and $1$ on $\overline{N}$.

Given distinct $x,y\in X$, choose open neighbourhoods $U,V$ of $x,y$
with disjoint closures, since [regular T₀ spaces are Urysohn](t0-regular-implies-urysohn.md).
Take $M,N\in\mathcal{N}$ with $x\in M\subseteq U$ and $y\in N\subseteq V$.
Their closures are disjoint, so the function for this pair separates
$x$ and $y$.

*The coarser topology.* Assign the countably many pairs to distinct
coordinates in $\mathbb{N}$, using the constant zero function on unused
coordinates. The resulting map $F\colon X\to[0,1]^{\mathbb{N}}$ is
continuous and injective. The cube is
[metrizable](countable-power-metrizable.md) and
[second countable](countable-power-second-countable.md), so its
subspace $F(X)$ is metrizable and second countable, hence
[separable](second-countable-implies-separable.md). Give $X$ the
topology of inverse images under $F$ of open sets in $F(X)$. It is
contained in the original topology by continuity and makes $F$ a
homeomorphism onto $F(X)$. $\blacksquare$
