---
name: An orbit meets at most two quasicomponents when homeomorphisms commute
kind: general
concerns:
  properties: [abelian-homeomorphism-group, connected-quasicomponents]
status: lean
lean: TopologyByExample.AbelianClopens.orbit_subset_union
---
## Statement

Suppose $X$ has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Each orbit meets at most two quasicomponents, where the quasicomponent
of $x$ is the intersection of its clopen neighbourhoods.

## Proof

Suppose $x,y,z$ are in a single orbit and in three different
quasicomponents. Choose a homeomorphism $g$ with $g(x)=y$. Take
disjoint clopen neighbourhoods $U,V$ of $x,y$ that both miss $z$.
Indeed, separate $x$ and $y$ by a clopen partition, then intersect
each part with a clopen neighbourhood of its point missing $z$.

The clopen set $A=U\cap g^{-1}(V)$ contains $x$. Swap $A$ and $g[A]$
by $g$ and its inverse, leaving all other points fixed. This is a
homeomorphism, since the pieces are clopen. It fixes $z$ and moves
$x$. But any homeomorphism fixing $z$ fixes all its translates by
commutativity, giving a contradiction. $\blacksquare$
