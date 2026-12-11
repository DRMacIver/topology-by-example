---
name: Localising a homeomorphism to a clopen neighbourhood
kind: general
concerns:
  properties: [open-orbits]
status: lean
lean: TopologyByExample.HomeoGroups.localize_clopen
---
## Statement

Let $X$ have [open homeomorphism orbits](../properties/open-orbits.md), let $C$ be a clopen neighbourhood of $x$, and let $F\subseteq X$ be finite. There is a finite $E\subseteq X$ such that every homeomorphism $g$ fixing $E$ pointwise agrees near $x$ with a homeomorphism fixing $F\cup(X\setminus C)$ pointwise.

## Proof

Let $D$ be the intersection of $C$ with the orbit of $x$. This is clopen since the other orbits are open as well.

Suppose first that every clopen neighbourhood of $x$ contains $D$. Take $E=F\cup\{x\}$. If $g$ fixes $E$ pointwise, both $g(D)$ and $g^{-1}(D)$ contain $D$, so $g(D)=D$. Use $g$ on $D$ and the identity elsewhere.

Otherwise split $C$ into disjoint clopen sets $A,B$ with $x\in A$ and $h(x)\in B$ for some homeomorphism $h$ of $X$. For any homeomorphism $t$ define $S_t$ to exchange each $z\in A$ with $t(z)$ whenever $t(z)\in B$, fixing the remaining points. This is a homeomorphism since it acts by $t$ and $t^{-1}$ on the disjoint clopen sets $A\cap t^{-1}(B)$ and $B\cap t(A)$, respectively.

Take $E=\{x\}\cup F\cup h^{-1}(F)$. If $g$ fixes $E$ pointwise, then $h\circ g$ agrees with $h$ on $F$, and their inverses also agree there. Hence $S_{h\circ g}$ and $S_h$ agree on $F$. The composite $S_h^{-1}\circ S_{h\circ g}$ fixes $F$ and every point outside $C$. For $z$ sufficiently close to $x$, both $z$ and $g(z)$ belong to $A$ and $h(g(z))$ belongs to $B$. The first exchange sends $z$ to $h(g(z))$ and the second sends it to $g(z)$. $\blacksquare$
