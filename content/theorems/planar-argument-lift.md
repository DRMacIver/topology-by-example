---
name: 'Lifting circle maps on nonseparating plane continua'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.Nonseparating.lift
---
## Statement

Let $K\subseteq\mathbb C$ be a nonempty
[continuum](../properties/continuum-space.md) with
[connected](../properties/connected.md) complement. Every continuous
map $h:K\to\mathbb R/\mathbb Z$ has a *continuous real lift*, a
continuous $H:K\to\mathbb R$ whose reduction modulo one equals $h$.

## Proof

Write $b_p(z)$ for the argument of $z-p$ modulo one. First consider
$b_p|_K$ with $p\notin K$. For $p$ sufficiently far away the directions
from $p$ to $K$ lie in an open semicircle, so the argument lifts.
Any other point of the open connected complement can be joined to
this one by a path in the complement. Moving the centre along this
path changes the argument by a continuous real function on $K$.
Indeed, fix an observation point off the path. Subdivide the path
finely enough that on each piece all directions lie in an open
semicircle. By compactness the same semicircles work in a
neighbourhood of the observation point. The change on each piece
is the difference of two arguments in the same half-turn interval,
so their sum varies continuously there.

We reduce the general case to these arguments. Regard $h$ as a unit
complex number via $t\mapsto e^{2\pi i t}$ and prescribe the
constant $1$ outside a large disc
containing $K$ in its interior. Extend the resulting function to the
plane by applying the Tietze extension theorem to its two real
coordinates. On the closed set $S$
where the modulus is at least $1/2$, take its direction $g$. The
complement of the interior of $S$ is compact and misses $K$, so finitely
many open discs disjoint from $K$ cover it.

Adjoin the corresponding closed discs one at a time, keeping a
continuous circle map $g$ on the enlarged closed set such that
$h-g|_K$ has a real lift. To adjoin the disc about $p$, discard the old
values in its interior. Where the old set meets its circumference,
$g-nb_p$ has a continuous real lift for some integer $n$. To see this,
parametrise the circumference by one turn on $[0,1]$. A circle map on
a closed subset of the interval lifts, by interpolating across the
gaps with shortest arcs and then lifting on the interval. Uniform
continuity ensures continuity at accumulating gaps. If both endpoints
occur, subtract the integer difference of the lifted endpoint values
times the parameter, so the lift descends to the circumference.

Use $g-nb_p$ on the retained part of the old set and extend the lifted
real boundary values over the disc by the Tietze extension theorem.
Reducing modulo one gives the required map on the union. The correction
on $K$ lifts by the first paragraph. After the last disc the map on the
whole plane lifts because the plane is simply connected. Adding back
the corrections gives a lift of $h$. $\blacksquare$

In particular, a continuous self-map $f$ of $K$ without a fixed point
admits a continuous real argument for the
[displacement](planar-displacement-scale.md) $x-f(x)$.
Here angles are measured in turns.
