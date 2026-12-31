---
name: 'A minimal invariant set of uniform failures of local connectedness'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, locally-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.bad_orbits
---
## Statement

Let $f$ be a continuous fixed-point-free self-map of a nonempty
plane [continuum](../properties/continuum-space.md) $K$
with [connected](../properties/connected.md) complement.
There are $b>0$ and a nonempty compact subset $M$ of $K$ such that
$f(M)=M$ and
$$
 \overline{\{f^n(x):n\ge0\}}=M\qquad(x\in M).
$$
For each $x\in M$ the relative ball $K\cap B(x,b)$ contains no
connected neighbourhood of $x$ in $K$. The neighbourhoods in this
statement need not be open.

## Proof

*Limiting starting points.* Take $a,R$ from the
[displacement estimate](planar-displacement-scale.md). From
$(x,t)$ allow a step to $(u,|f(x)-f(y)|)$ when $x,y\in K$,
$|x-y|<2t$, the images are [blocked](planar-blocked-chains.md)
at radius $a$ and some positive chain scale, and $u$ is either
image. The chain scale may change from step to step.

Let $S$ be the set of starting pairs from which a finite sequence
of steps reaches a radius above $R$. For each $0<r\le R$ there
is a pair $(x,r)\in S$ by the
[successive detours theorem](planar-escaping-detours.md) with
$\alpha=2$. Hence
$$
 P=\{x\in K:(x,0)\in\overline S\}
$$
is nonempty by compactness of $K$, and it is closed in $K$.

*Removing the first step.* If $x\in P$, take starting pairs
$(x_j,t_j)\to(x,0)$ from $S$. Eventually $t_j<R$, so a first
step is required. Its partners $y_j$ tend to $x$. By continuity
both images tend to $f(x)$ and the next radii tend to zero.
After the first step there is still a finite sequence reaching
a radius above $R$, so $f(x)\in P$.

A connected neighbourhood of $f(x)$ contained in $B(f(x),a/2)$
would eventually contain both images and lie inside the $a$-ball
about either one. In every open thickening of $K$ intersected
with this ball, it would put the images in the same connected
component. That component is path connected because the ambient
set is open in the plane. This contradicts blocking at the first
step. Thus the neighbourhood obstruction holds on $f(P)$ with
$b=a/2$.

*Minimality.* Among the nonempty compact subsets of $P$ mapped
into themselves, choose a minimal one by Zorn's lemma. A descending
chain has nonempty intersection by compactness. Both $f(M)$ and
the closure of each forward orbit in $M$ are nonempty compact
subsets of $M$ mapped into themselves. Hence both equal $M$,
and $M\subseteq f(P)$ gives the obstruction. $\blacksquare$
