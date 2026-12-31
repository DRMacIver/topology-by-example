---
name: Equicontinuous motion on compact connected aspherical CW-complexes
kind: general
concerns:
  properties: [compact, connected, cw-complex, aspherical, admits-topological-group-structure, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.CWComplexes.group_iff_equicontinuous_motion
---
## Statement

Let $X$ be a [compact](../properties/compact.md)
[connected](../properties/connected.md)
[aspherical](../properties/aspherical.md)
[CW-complex](../properties/cw-complex.md) with at least two points.
Give $X$ its compatible uniformity. Then $X$
[admits a topological group structure](../properties/admits-topological-group-structure.md)
if and only if it has a fixed-point-free homeomorphism $h$ with every
orbit dense and the family $\{h^k:k\in\mathbb Z\}$ equicontinuous.
Orbits here include both positive and negative iterates.

## Proof

*Equicontinuity and compactness.* For a family of maps $X\to X$,
equicontinuity is equivalent to compactness of its closure in $C(X,X)$
with the compact-open topology. Indeed, for a compact closure $K$ the
evaluation map $K\times X\to X$ is continuous, hence uniformly
continuous. This gives equicontinuity.

Conversely, take the closure of an equicontinuous family in the
topology of pointwise convergence. It is compact by
[Tychonoff's theorem](tychonoff.md). It remains equicontinuous,
since the bounds defining equicontinuity can be taken in closed
entourages and passed to pointwise limits. Thus its members are
continuous. On this closure, pointwise convergence implies uniform
convergence. For a given entourage $U$ choose a symmetric entourage
$V$ with $V\circ V\circ V\subseteq U$. Cover $X$ by finitely many
neighbourhoods on each of which every map takes values $V$-close
to its value at the chosen centre. Two maps that are $V$-close at
these centres are $U$-close everywhere. Consequently the pointwise
closure is compact in the compact-open topology and contains the
compact-open closure.

*Constructing the motion.* A compatible group law makes $X$
[homeomorphic to a torus](cw-group-iff-torus.md). In that torus
choose $a$ with [dense powers](compact-abelian-dense-powers.md).
Translation by $a$ has all orbits dense. Since the torus has at
least two points, $a\ne 1$ and the translation is fixed-point-free.
After transport to $X$ the translations still form a compact family
in $C(X,X)$, being continuously parametrised by the torus. Thus the
iterates of this homeomorphism are equicontinuous.

Conversely, equicontinuity gives relatively compact iterates by the
first part. Even one dense orbit now gives a
[compatible group law by evaluation](compact-iterates-translation.md).
$\blacksquare$
