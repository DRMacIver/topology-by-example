---
name: A measurable cardinal bound from closed discrete kernels
kind: implication
hypotheses: [van-douwen-d-space, ~closed-discrete-continuum, gdelta-points]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.of_gdelta_vanDouwen
---
## Statement

Every [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
with [$G_\delta$ points](../properties/gdelta-points.md) and
[no closed discrete subset of size $\mathfrak c$](../properties/closed-discrete-continuum.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

Suppose $\mathcal F$ is a free countably complete ultrafilter on $X$.
As in the [countable order argument](gdelta-countable-order-below-measurable.md),
each point $x$ has an open neighbourhood $N(x)$ outside $\mathcal F$,
and at most $\mathfrak c$ sets outside $\mathcal F$ cannot cover $X$.
But there is a closed discrete $D$ with $X=\bigcup_{d\in D}N(d)$,
and $|D|<\mathfrak c$, a contradiction. $\blacksquare$
