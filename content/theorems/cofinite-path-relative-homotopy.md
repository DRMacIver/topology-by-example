---
name: 'Relative homotopies into cofinite spaces with a nonconstant path'
kind: general
concerns:
  properties: [has-cofinite-topology, totally-path-disconnected, weakly-contractible]
status: lean
lean: TopologyByExample.HasCofiniteTopology.homotopicRel
---
## Statement

Suppose $X$ has the [cofinite topology](../properties/has-cofinite-topology.md)
and admits a [nonconstant path](../properties/totally-path-disconnected.md).
Two continuous maps $f,g\colon Y\to X$ from a metric space that agree
on a closed set $A$ are homotopic relative to $A$.

## Proof

On $\{0\}\times Y$ prescribe $f$, on $\{1\}\times Y$ prescribe $g$,
and on $[0,1]\times A$ use the common restriction at every time.
These maps agree on overlaps and their domains are closed, so they give
a continuous map on a closed subset of $[0,1]\times Y$.
[Extend it](cofinite-path-extension.md) to obtain the homotopy. $\blacksquare$
