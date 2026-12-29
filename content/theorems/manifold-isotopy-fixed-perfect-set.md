---
name: Confining fixed points to a prescribed perfect subset of a manifold
kind: general
concerns: {properties: [compact, connected, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.isotopy_fixed_in_perfect
---
## Statement

Let $X$ be a [compact](../properties/compact.md)
[connected](../properties/connected.md) metric space in which every
point is the image of $0$ under an open embedding $\mathbb R^m\to X$,
for some fixed $m\ge 2$. Let $P\subseteq X$ be a nonempty closed set
without isolated points.

There is an isotopy $H_t$ starting at the identity such that every
fixed point of $H_1$ belongs to $P$. Each $H_t$ is a homeomorphism,
and $H_t(x)$ and $H_t^{-1}(x)$ are continuous in $(t,x)\in[0,1]\times X$.

## Proof

Choose an isotopy $G_t$ starting at the identity whose endpoint fixed
set $K$ admits finite covers by
[disjoint open chart boxes](manifold-generic-coincidences.md)
of arbitrarily small diameter, taking the identity as the comparison
map. The set $K$ is compact. The
[placement theorem](manifold-placement-perfect-set.md) gives a
homeomorphism $\psi$ of $X$ carrying $K$ into $P$.
Now $H_t=\psi G_t\psi^{-1}$ is an isotopy starting at the identity
with endpoint fixed set $\psi(K)\subseteq P$. $\blacksquare$
