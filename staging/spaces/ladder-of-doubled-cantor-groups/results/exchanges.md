---
name: Exchanging two points
order: 2
status: lean
lean: TopologyByExample.RigidLadder.swappable
---
## Statement

The space $Z$ has [small exchanges](../../../theorems/small-exchanges-strongly-2-homogeneous.md): for different points $p,q\in Z$ with neighbourhoods $U$ and $V$ there is a homeomorphism $h$ of $Z$ with $h(p)=q$ and $h(q)=p$ such that every point $x$ with $h(x)\ne x$ satisfies $x\in U$ and $h(x)\in V$, or $x\in V$ and $h(x)\in U$.

## Proof

We may assume that $U$ and $V$ are disjoint, because $Z$ is [Hausdorff](../t2.md). By the description of the [topology](topology.md) every point of $Z$ has an open neighbourhood that is homeomorphic to an open and closed subset of $S$. So there are open and closed sets $C,C'\subseteq S$ and homeomorphisms $e$ from $C$ and $f$ from $C'$ onto open subsets of $Z$ such that
$$
p=e(s)\in e(C)\subseteq U,\qquad q=f(t)\in f(C')\subseteq V .
$$
The space $S$ is [homogeneous](../../cantor-group-with-rigid-subgroup-doubled/results/exchanges.md). Let $u$ be a homeomorphism of $S$ with $u(s)=t$, and let $K=C\cap u^{-1}(C')$. This is an open and closed set that contains $s$. The sets $e(K)$ and $f(u(K))$ are open and compact, and they are disjoint. Let $h$ exchange $e(x)$ and $f(u(x))$ for all $x\in K$ and fix all other points. Then $h$ is a homeomorphism with the required
properties. $\blacksquare$
