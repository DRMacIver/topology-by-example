---
name: A criterion for coherence using ultrafilter limits
kind: general
status: lean
lean: TopologyByExample.coherentSpace_of_directed_limits
concerns:
  properties: [coherent]
---
## Statement

Suppose that whenever an ultrafilter on $X$ has limits $x$ and $y$,
it has a limit $z$ lying in every neighbourhood of both $x$ and $y$.
Then $X$ is [coherent](../properties/coherent.md).

## Proof

Let $K,L$ be compact saturated sets. An ultrafilter containing their
intersection has a limit $x$ in $K$ and a limit $y$ in $L$. Take $z$
as in the hypothesis. By saturation $z$ belongs to both $K$ and $L$,
so the intersection is compact. $\blacksquare$
