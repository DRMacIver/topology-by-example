---
name: Distinguishable points without disjoint neighbourhoods lie in a clopen hyperconnected component
kind: general
concerns:
  properties: [r0, strongly-locally-homogeneous, r1, hyperconnected, connected]
status: lean
lean: TopologyByExample.StrongLocalSeparation.component
---
## Statement

Let $X$ be [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
and [R₀](../properties/r0.md). Write $x\,R\,y$ if $x$ and $y$ have
no disjoint open neighbourhoods. Suppose $x\,R\,y$ and $x,y$ are
[topologically distinguishable](../properties/r1.md).
Then the class $R(x)=\{z\in X:x\,R\,z\}$ equals the connected
component of $x$, and this component is clopen and
[hyperconnected](../properties/hyperconnected.md).

## Proof

The relation $R$ is reflexive, symmetric and
[transitive](strong-local-separation-transitive.md), so $R(x)=R(y)$.
Each $z\in R(x)$ is distinguishable from at least one of $x,y$.
Using that point as the representative of the class shows that
[$R(x)$ is a neighbourhood of $z$](strong-local-separation-neighbourhood.md).
Thus $R(x)$ is open. It is closed because every point outside it has
an open neighbourhood disjoint from some neighbourhood of $x$.

Any two nonempty relatively open subsets of $R(x)$ are open in $X$,
and a point of one is related to a point of the other. Hence they meet.
Thus $R(x)$ is hyperconnected and in particular connected.
Since it is clopen, the [component of $x$ lies in it](preconnected-subset-clopen.md),
so it is the whole component. $\blacksquare$
