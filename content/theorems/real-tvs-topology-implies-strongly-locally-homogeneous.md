---
name: Real topological vector spaces are strongly locally homogeneous
kind: implication
hypotheses: [real-tvs-topology]
conclusion: strongly-locally-homogeneous
status: lean
lean: TopologyByExample.RealVectorTopologySpace.slh
---
## Statement

Every [real topological vector space](../properties/real-tvs-topology.md)
is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

Let $a$ lie in an open set $U$ of such a space $E$.
Choose open neighbourhoods $V$ of $a$ and $W$ of zero such that
$V-W\subseteq U$. As a
[topological group](real-tvs-topology-implies-admits-topological-group-structure.md),
$E$ is [completely regular](admits-group-implies-completely-regular.md).
Take a continuous $g:E\to[0,1]$ equal to $1$ at $a$ and zero outside $V$.

For all $b$ sufficiently close to $a$ we have $[-2,2]v\subseteq W$
where $v=b-a$, by continuity of scalar multiplication and compactness
of $[-2,2]$. [Regularise $g$ in direction $v$](vector-directional-regularization.md)
to obtain $f$. Then $f(a)=1$, and $f(x)=0$ for $x\notin U$ since
$x+[-2,2]v$ misses $V$. Thus the
[homeomorphism](vector-scalar-displacement.md) $x\mapsto x+f(x)v$
takes $a$ to $b$ and fixes every point outside $U$.

The homeomorphisms fixing the complement of $U$ consequently have
open orbits in $U$. If $U$ is connected, there can be only one such
orbit for nonempty $U$. Connected open sets form a basis because $E$
is [locally injectively path connected](real-tvs-topology-implies-locally-injectively-path-connected.md). $\blacksquare$
