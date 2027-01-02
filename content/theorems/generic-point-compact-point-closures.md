---
name: 'Compactness from a generic point and compact point closures'
kind: implication
hypotheses: [compact-point-closures, has-generic-point]
conclusion: compact
status: lean
lean: TopologyByExample.CompactPointClosures.compact_of_generic
---
## Statement

A space with a [generic point](../properties/has-generic-point.md)
and [compact point closures](../properties/compact-point-closures.md)
is [compact](../properties/compact.md).

## Proof

The closure of the singleton consisting of the generic point
is the whole space. $\blacksquare$
