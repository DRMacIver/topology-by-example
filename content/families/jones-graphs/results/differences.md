---
name: 'Dense sets with separated differences'
order: 24
status: lean
lean: TopologyByExample.JonesGraph.Example.separated
---
## Statement

For every countable $D\subseteq X$ there is a countable dense
$E\subseteq X$ such that no nonzero difference of first coordinates
of points of $E$ is a rational multiple of a difference of first
coordinates of points of $D$.

## Proof

List a countable base of nonempty open sets. At each step choose
a point in the next basic open set whose first coordinate avoids
\[
\pi(p)+r(\pi(u)-\pi(v)),
\qquad u,v\in D,\quad r\in\mathbb Q,
\]
for each earlier choice $p$. Only countably many values are forbidden
and the basic open set has [size continuum](open-size.md). The chosen
points have the required property. $\blacksquare$
