---
name: 'An ultraparacompact space has the homotopy type of its component space'
kind: general
concerns:
  properties: [ultraparacompact, aspherical, trivial-first-homology]
status: lean
lean: TopologyByExample.UltraparacompactSpace.homotopyEquiv
---
## Statement

For an [ultraparacompact](../properties/ultraparacompact.md) space $X$, let $Q$ be the
space of connected components with the quotient topology. The
projection $q:X\to Q$ is a homotopy equivalence.

## Proof

Choose [a least point](ultraparacompact-least-points.md)
$s(C)$ in each component $C$. To see that $s:Q\to X$ is continuous,
suppose $s(C)\in U$ with $U$ open. Then $C\subseteq U$, so there is a
[clopen set](ultraparacompact-clopen-neighbourhood.md) $V$ with
$C\subseteq V\subseteq U$. Since $V$ is a union of components,
$q(V)$ is open and $s(q(V))\subseteq U$.

We have $qs=\mathrm{id}_Q$. Keep each $x$ fixed until time $1$ and
then send it to $s(q(x))$. This is a continuous homotopy from the
identity to $sq$. Indeed, the preimage of an open set $U$ is
$$
  ([0,1)\times U)\cup([0,1]\times (sq)^{-1}(U)),
$$
because $s(q(x))\in U$ implies $x\in U$. $\blacksquare$
