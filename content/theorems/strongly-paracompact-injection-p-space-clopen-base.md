---
name: A continuous injection into a zero-dimensional P-space forces a clopen base under strong paracompactness
kind: general
concerns: {properties: [strongly-paracompact, zero-dimensional, p-space, t1]}
status: lean
lean: TopologyByExample.ColourGraph.zero_dimensional_of_injection
---
## Statement

Suppose $X$ is [strongly paracompact](../properties/strongly-paracompact.md)
and admits a continuous injection $p:X\to D$ to a
[zero-dimensional](../properties/zero-dimensional.md) $T_1$ [P-space](../properties/p-space.md).
Then $X$ has a clopen base.

## Proof

For $x\in U$ with $U$ open, cover $X$ by $U$ and all sets
$X\setminus p^{-1}(H)$ with $H$ a clopen neighbourhood of $p(x)$.
These cover since $p$ is injective and clopens separate points of $D$.
Take a [clopen neighbourhood $C$ of $x$ covered by countably many
terms](strongly-paracompact-clopen-countable-subcover.md).
Intersect the corresponding $H$'s to get a clopen neighbourhood $K$
of $p(x)$ by the P-space property. The set $C\cap p^{-1}(K)$ is
clopen, contains $x$ and lies inside $U$. $\blacksquare$
