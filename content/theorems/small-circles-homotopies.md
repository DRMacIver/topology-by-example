---
name: 'Points fixed throughout a homotopy of an injection'
kind: general
concerns: {properties: [normal, t2, dim-at-most-one, connected]}
status: lean
lean: TopologyByExample.eq_at_of_homotopic_of_small_circles
---
## Statement

Let $Y$ be normal Hausdorff of dimension at most one. If $f:X\to Y$
is a continuous injection and $g:X\to Y$ is homotopic to $f$, then
$f(x)=g(x)$ at every $x$ with an embedded circle in each neighbourhood.

## Proof

A homotopy supplies a path of maps from $f$ to $g$ in the compact-open
topology. For a subbasic open set given by a compact $K\subseteq X$ and
an open $V\subseteq Y$, the times at which the whole of $K$ maps into
$V$ form an open set by the tube lemma. A disagreement at $x$ would
[separate the endpoints by a clopen set](small-circles-clopen-maps.md),
contrary to connectedness of the interval. $\blacksquare$
