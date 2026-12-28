---
property: has-compact-set-of-countable-character
value: false
status: lean
lean: TopologyByExample.IdealPoint.Ranked.function_no_compact
lean_proof: 'TopologyByExample.IdealPoint.Ranked.function_no_compact G'
---
Suppose a nonempty compact $K$ has a countable neighbourhood base.
Fix $x\in K$. In each member choose a basic cylinder about $x$
in [difference coordinates](../results/coordinates.md). The set
$C$ of coordinates tested by these cylinders is countable.

Take a tuple $y$ agreeing with $x$ on $C$ and nonzero elsewhere.
Its support is uncountable, so it lies outside the compact image
of $K$ in the full product. Separate that image and $y$ by
disjoint open sets. The first contains the trace of one of the
chosen cylinders, and the second contains a basic cylinder about
$y$. A finitely supported tuple matching $y$ on the finite
coordinates tested by these two cylinders belongs to both traces,
a contradiction. $\blacksquare$
