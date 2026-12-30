---
name: 'A common length scale for displacement and argument'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.displacement
---
## Statement

Let $K\subseteq\mathbb C$ be a nonempty
[continuum](../properties/continuum-space.md) and let $f:K\to K$
be continuous without fixed points. Put
$$
 a=\frac18\min_{x\in K}|x-f(x)|.
$$
A triple $a,R,A$ gives *displacement data* if $A(x)$ is a continuous
real argument of $x-f(x)$ in turns, $0<R\le\min(1,a/16)$, and for
$x,y\in K$,
$$
 |x-y|<2R\quad\Longrightarrow\quad
 |f(x)-f(y)|<a\quad\text{and}\quad |A(x)-A(y)|<1/4.
$$
If the complement of $K$ is [connected](../properties/connected.md),
then displacement data exist.

## Proof

The displacement has a positive minimum by compactness and the absence
of fixed points. Its direction has a
[continuous real lift](planar-argument-lift.md). Choose $R$ by uniform
continuity of the map and this lift on $K$. $\blacksquare$
