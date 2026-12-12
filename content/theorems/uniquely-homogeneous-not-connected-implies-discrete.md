---
name: Disconnected uniquely homogeneous spaces are discrete
kind: implication
hypotheses: [uniquely-homogeneous, ~connected]
conclusion: discrete
status: lean
lean: TopologyByExample.HomeoGroups.uniquelyHomogeneous_disconnected_discrete
---
## Statement

Every [disconnected](../properties/connected.md)
[uniquely homogeneous](../properties/uniquely-homogeneous.md) space is
[discrete](../properties/discrete.md).

## Proof

In a uniquely homogeneous space $X$, any homeomorphism fixing a point
is the identity. Let $U$ be a nonempty proper clopen subset of $X$.
For $x,y\in U$ let $f$ be the homeomorphism carrying $x$ to $y$.

The clopen set $A=U\cap f^{-1}(X\setminus U)$ is disjoint from $f(A)$.
Act by $f$ on $A$, by $f^{-1}$ on $f(A)$ and by the identity elsewhere.
This gives a homeomorphism since the three pieces are clopen and the map
is its own inverse. It fixes $x$, which lies in $U$ and maps under $f$
into $U$. Hence it is the identity. This forces $A$ to be empty, so
$f(U)\subseteq U$. Applying the same argument to $f^{-1}$ and $y$ gives
$f(U)=U$.

Now acting by $f$ on $U$ and by the identity outside $U$ gives a
homeomorphism fixing a point outside $U$. It too is the identity,
so $x=y$. Thus every nonempty proper clopen set is a singleton.
A disconnection partitions $X$ into two such sets. Both singletons
are open, so $X$ is discrete. $\blacksquare$
