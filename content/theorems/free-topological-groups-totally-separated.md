---
name: Free topological groups on totally separated spaces
kind: general
status: lean
lean: TopologyByExample.totallySeparatedSpace_freeTopGroups
concerns:
  properties: [totally-separated]
---
## Statement

If $X$ is a [totally separated](../properties/totally-separated.md) space, then the [free topological group](../operators/free-topological-group.md) $F(X)$ and the [free abelian topological group](../operators/free-abelian-topological-group.md) $A(X)$ are totally separated.

## Proof

Let $g\neq h$ be elements of $F(X)$, and let $E\subseteq X$ be the finite set of points that occur in the reduced words for $g$ and $h$. Any two points of $E$ are separated by a clopen subset of $X$. Finitely many clopen sets therefore give a continuous map $f$ from $X$ to a finite discrete space $Q$ that is injective on $E$. Give the free group on $Q$ the discrete topology. By the universal property $f$ extends to a continuous homomorphism from $F(X)$ to this group. The images of $g$ and $h$ are different, since $f$ is injective on $E$. The preimage of the image of $g$ is a clopen set that contains $g$ but not $h$. The same argument, with the free abelian group on $Q$, applies to $A(X)$. $\blacksquare$
