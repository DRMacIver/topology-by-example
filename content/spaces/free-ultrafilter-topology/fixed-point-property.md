---
value: true
status: lean
lean: TopologyByExample.UltrafilterTopology.fixedPointProperty
---
Suppose $f$ is continuous without a fixed point. Color the points with four
colors so that $x$ and $f(x)$ always differ in color. To see that this
is possible, first impose only the constraints indexed by a finite set $S$.
Some $x\in S$ has at most one predecessor in $S$, by counting arrows.
Omit its constraint, color by induction, then recolor $x$ to avoid the
colors of $f(x)$ and its possible predecessor. Compactness of the product
of the finite color spaces now gives a coloring for all constraints.

One color class $U$ belongs to the ultrafilter. Its inverse image is open
and disjoint from $U$, hence empty. For each $x$ the inverse image of
$U\cup\{f(x)\}$ is a nonempty open set, so the fiber over $f(x)$ belongs
to the ultrafilter. Distinct fibers are disjoint, forcing the map to be
constant, a contradiction. $\blacksquare$
