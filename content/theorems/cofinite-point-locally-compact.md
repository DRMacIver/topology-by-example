---
name: A cofinite-point extension is locally compact iff the space is
kind: transfer
operator: cofinite-point
rule: iff-all
property: locally-compact
status: lean
lean: TopologyByExample.CofinitePoint.locallyCompactSpace_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
[locally compact](../properties/locally-compact.md) if and only if $X$
is locally compact.

## Proof

At each original point the open neighbourhoods contained in $X$ form
a local base in the extension. Thus compact neighbourhoods can be found
inside each of these sets in the extension exactly when they can in $X$.
At the new point every open neighbourhood is
[compact](cofinite-point-compact.md). $\blacksquare$
