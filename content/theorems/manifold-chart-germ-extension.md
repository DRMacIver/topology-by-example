---
name: Extending a chart expression from a locally realisable germ
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.CanLocalize.extend_closedBall
---
## Statement

Let $E$ be a real normed space with
[compact](../properties/compact.md) closed balls, $X$ a metric
space and $e\colon E\to X$ an open embedding. Put
$D=\overline B(0,R)$, and let $h$ be a homeomorphism of $X$
such that $h(e(D))\subseteq e(E)$.

Suppose some $o\in B(0,R)$ has the following property. For every
neighbourhood $U$ of $e(o)$ there is a homeomorphism of $X$ fixing
the complement of $U$ and agreeing with $h$ on a neighbourhood of
$e(o)$. In particular $h(e(o))=e(o)$.

There is a homeomorphism $H$ of $E$, equal to the identity outside
a compact set, such that
$$
e(H(x))=h(e(x))\qquad (x\in D).
$$

## Proof

The fixed point assertion follows by taking $U$ to omit $h(e(o))$
if that point differs from $e(o)$. A homeomorphism fixing
$h(e(o))$ cannot also carry $e(o)$ to it.

Choose $r>R$ with $h(e(B(0,r)))\subseteq e(E)$ by compactness of
$D$ and openness of $e(E)$. Write $W=e(B(0,r))$. Choose a
homeomorphism $A$ agreeing with $h$ on a neighbourhood $N$ of
$e(o)$ and fixing the complement of a compact subset of $W$.

There is a homeomorphism $j$ of $X$ fixing the complement of a
compact subset of $W$ with $j(e(D))\subseteq N$. Indeed, $W$
is homeomorphic to $E$ by radially expanding the open ball. By
translation we may send $e(o)$ to zero. In these coordinates take
a closed ball about zero containing the compactum, and compress
it into a smaller ball inside the given neighbourhood. Change
the radii by a strictly increasing piecewise linear homeomorphism
fixing zero and all sufficiently large radii. This gives the
required homeomorphism on $W$, extending by the identity outside
$W$.

Now put
$$
G=h j^{-1} h^{-1} A j.
$$
For $y\in e(D)$ we have $A(j(y))=h(j(y))$ and hence $G(y)=h(y)$.
If $C$ is a compact subset of $W$ outside which both $A$ and $j$
are the identity, $G$ fixes the complement of $C\cup h(C)$.
This union is compact and contained in $e(E)$. Thus $G$ maps
$e(E)$ onto itself and $H=e^{-1}Ge$ has the required properties.
$\blacksquare$
