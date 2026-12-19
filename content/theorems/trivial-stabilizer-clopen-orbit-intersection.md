---
name: Orbits in a clopen set missing a point with trivial stabilizer
kind: general
concerns:
  properties: [nontrivial-point-stabilizers, finitely-many-orbits, connected]
status: lean
lean: TopologyByExample.PointStabilizers.clopen_injOn
---
## Statement

Suppose $x\in X$ has [trivial stabilizer](../properties/nontrivial-point-stabilizers.md).
Every clopen set missing $x$ meets each homeomorphism orbit at most once.

## Proof

Two homeomorphisms agreeing at $x$ must coincide, since composing the
first with the inverse of the second gives a homeomorphism fixing $x$.

Let $U$ be clopen with $x\notin U$, and take a homeomorphism $g$ of $X$.
Suppose $y,g(y)\in U$. Put $A=U\setminus g^{-1}[U]$. Swap the disjoint
clopen sets $A$ and $g[A]$ by $g$ and $g^{-1}$ respectively, fixing
all remaining points. This involution fixes $y$ since $y\notin A$ and
$g[A]$ misses $U$.

If $g^{-1}(x)\in U$, it belongs to $A$. The inverse of the swap
therefore agrees with $g^{-1}$ at $x$, so the swap equals $g$ and
$g(y)=y$. Otherwise the swap fixes $x$, hence is the identity. This
forces $A=\varnothing$, so $g[U]\subseteq U$.

Apply the same argument to $g^{-1}$ and $g(y)$. Either $g(y)=y$
or $g$ preserves $U$ setwise. In the latter case its restriction to $U$
extended by the identity outside $U$ fixes $x$, so is the identity.
Again $g(y)=y$. $\blacksquare$
