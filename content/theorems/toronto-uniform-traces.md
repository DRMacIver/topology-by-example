---
name: Uniform closure traces in a Toronto space
kind: general
concerns: {properties: [toronto, has-isolated-point, finite]}
status: lean
lean: TopologyByExample.TorontoTraces.uniform
---
## Statement

Let $X$ be an infinite [Toronto space](../properties/toronto.md)
of cardinality $\kappa$ with dense set $I$ of isolated points.
If fewer than $\kappa$ distinct [labels](toronto-counting-traces.md)
$L(x)$ occur on $X\setminus I$, all those labels are equal.

## Proof

Delete all nonisolated points whose label occurs just once. Fewer
than $\kappa$ points are deleted. The remaining subspace contains
$I$ and has no uniquely occurring label. Since a homeomorphism
to it preserves equality and inequality of labels, the original
space had no uniquely occurring label either.

Now if a label occurs $\kappa$ times, keep just those points
and $I$. This shows there is only one label. If some label occurs
fewer than $\kappa$ times, keep just one point with that label
and every point with another label, together with $I$. This gives
a homeomorphic subspace with a uniquely occurring label, impossible. $\blacksquare$
