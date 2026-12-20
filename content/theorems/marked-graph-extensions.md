---
name: Fixed-point-free extensions from the vertices of a marked graph
kind: general
concerns:
  properties: [fixed-point-property]
status: lean
lean: TopologyByExample.MarkedGraph.extends_iff
---
## Statement

Let $G$ be a finite multigraph without isolated vertices, allowing loops
and parallel edges. Give its realization the ordinary topology coarsened
by keeping just the open sets that miss all vertices or have countable
complement.

A function $f$ from the vertices to themselves extends to a continuous
self-map without fixed points exactly when it moves every vertex and,
for each edge $e$ with ends $a,b$, there is a walk from $f(a)$ to $f(b)$
avoiding $e$. A walk may have length zero. It can traverse edges in
either direction.

## Proof

*The moving cut.* A continuous self-map remains continuous for the
ordinary topology by the [map criterion](marked-coarsening-maps.md).
Parametrize $e$ by $e(t)$ for $0\le t\le 1$, from $a$ to $b$. Colour
the vertices reachable from $f(a)$ without $e$ red and the rest blue.
Every edge other than $e$ is monochromatic. At time $t$, colour
$e([0,t])$ like $a$ and $e([t,1])$ like $b$.

For the image path $\gamma$ of $e$, the times at which $\gamma(t)$
lies on the red side form a closed set. Each fixed red edge contributes
a closed set by compactness. For the initial segment of $e$ when $a$ is
red, project the compact subset of the unit square given by
$\gamma(t)=e(s)$ and $s\le t$ onto the time coordinate. For a red
terminal segment use $s\ge t$. There are only finitely many pieces.
Blue times are closed for the same reason. The two sets cover the
interval and are disjoint, since a point of both colours can only be
$e(t)$, excluded by the absence of fixed points. The path starts red
and therefore ends red. Since $f(b)\ne b$, its endpoint cannot
be the cut point at time one. Thus $f(b)$ is reachable without $e$.

*Lifting the walks.* Map each edge along a chosen avoiding walk,
linearly on each step. If $f(a)=f(b)$, replace a zero-length walk by
going out and back along an incident edge. Such an edge exists, and
the common image is neither endpoint of $e$. The maps agree at
vertices, so they paste to an ordinarily continuous map. Each step
has finite fibres. The whole map therefore has finite fibres, hence
is continuous for the marked topology by the map criterion. Every
open edge misses its image and all vertices move. $\blacksquare$
