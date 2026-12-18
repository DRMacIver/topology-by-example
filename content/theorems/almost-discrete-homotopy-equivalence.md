---
name: 'The homotopy type of an almost discrete space'
kind: general
concerns:
  properties: [almost-discrete, totally-separated]
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.homotopyEquiv
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space is homotopy equivalent to
a nonempty [totally separated](../properties/totally-separated.md) subspace.

## Proof

Let $p$ be the nonisolated point and put
$$
G=\{x:p\in\overline{\{x\}}\},\qquad
Y=\{p\}\cup(X\setminus G).
$$
For each $x\notin G$ the singleton $\{x\}$ is clopen, since it is
open and its complement is a neighbourhood of $p$ containing only
isolated points besides $p$. These singletons separate any two
distinct points of $Y$.

Define $r:X\to X$ by sending $G$ to $p$ and fixing the remaining points.
Every open set containing $p$ contains $G$ and is its own preimage.
An open set missing $p$ has only isolated points in its preimage.
Thus $r$ is continuous and gives a retraction onto $Y$.

Take $H(t,x)=x$ for $t<1$ and $H(1,x)=r(x)$. For any open $U$ we have
$r^{-1}(U)\subseteq U$, so
$$
H^{-1}(U)=([0,1)\times U)\cup([0,1]\times r^{-1}(U)).
$$
This proves continuity and gives a homotopy from the identity to $r$. $\blacksquare$
