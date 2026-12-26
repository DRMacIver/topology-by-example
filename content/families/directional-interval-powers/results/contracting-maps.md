---
name: 'Contracting maps into a block'
status: lean
lean: TopologyByExample.DirectionalInterval.Block.contract
order: 10
---
## Statement

For each block $B\subseteq D[a,b]$ choose an ordinary interior point.
Every continuous map $f:X\to B$ from a second countable metrizable
space is homotopic to the constant map at the chosen point.

## Proof

We deform $f$ into the ordinary interior of $B$. For $s>0$ we
seek a continuous choice of levels $g(s,x)$ in $(a,b)$ such that
$$
|g(s,x)-\pi f(x)|<s
$$
and the ordinary labels $O(g(s,x))$ approach each one-sided value of
$f$ from the correct side as $s$ decreases to zero.

*Countably many side conditions suffice.* Fix a countable base
of $X$. For a base element $U$ and a one-sided label $p$, record
$(\overline U,p)$ if $f(\overline U)$ contains $p$ and lies in
its sector. For each $U$ at most one left label is possible, since
of two such labels the higher would be outside the sector of the
lower. At most one right label is possible by the reverse inequality.
Whenever $f(x)$ is one-sided, regularity gives such a pair with
$x\in U$ and $p=f(x)$.

*Continuous choices at positive times.* Assign distinct positive
integers $n$ to the pairs. For the pair $(F,p)$ with number $n$,
require $O(g(s,x))$ to lie in the sector of $p$ when $x\in F$
and $s\le 1/n$. At each $(s,x)$ only finitely many of these
requirements apply. To see that the allowed levels form a nonempty
interval, intersect $B$ with the inverse image of the real interval
of radius $s$ about $\pi f(x)$ and with the required sectors. This
is an open neighbourhood of $f(x)$ and so contains an ordinary
point. For ordinary labels the sector restrictions are strict
one-sided inequalities, hence the set of allowed levels is convex.

Each allowed level remains allowed near $(s,x)$. Indeed the distance
bound is strict, and the closed sets $(0,1/n]\times F$ form a locally
finite family on the positive-time domain. Choose a constant allowed
level locally, then take a weighted average using a locally finite
partition of unity subordinate to this open cover. Such a partition
exists since the domain is metrizable. Convexity gives the required
continuous $g$.

*Continuity at time zero.* Set $H(0,x)=f(x)$ and
$H(s,x)=O(g(s,x))$ for $0<s\le 1$. Its levels are continuous at
time zero by the distance bound. Near $(0,x)$ with $f(x)$ one-sided
the corresponding condition on a closed neighbourhood keeps $H$
in the sector of $f(x)$. If $f(x)$ is ordinary, its sector contains
all ordinary labels. In both cases continuity of $f$ takes care
of the time-zero slice itself. This proves continuity of $H$.
At time one the image is ordinary, so straight interpolation of
levels completes the homotopy. $\blacksquare$
