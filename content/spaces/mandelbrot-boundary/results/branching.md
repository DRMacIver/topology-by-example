---
name: 'Parameters with three or more rays'
status: lean
lean: TopologyByExample.countable_triple_parameterRays
order: 9
---
## Statement

At most countably many parameters are landing points of more than two external rays.

## Proof

By the [component count](accesses.md), each such parameter $p$ separates $M$ into
at least three components. They are open in $M$ by
[local connectedness](../../mandelbrot-set/locally-connected.md). Choose three points
of a fixed countable dense subset, one in each of three components.
The triple determines $p$. Each component becomes connected to $p$ on restoring it,
since its closure must meet $p$ by connectedness of $M$. For any other point $q$,
at least two of the chosen components avoid $q$, so the two corresponding points
remain connected through $p$ after deleting $q$. There are only countably many triples. $\blacksquare$
