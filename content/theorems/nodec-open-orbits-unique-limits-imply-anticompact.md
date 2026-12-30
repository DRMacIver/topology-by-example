---
name: 'Nodec spaces with open orbits and unique sequential limits are anticompact'
kind: implication
hypotheses: [nodec, open-orbits, unique-sequential-limits]
conclusion: anticompact
status: lean
lean: TopologyByExample.NodecDensity.anticompact
---
## Statement

Every [nodec](../properties/nodec.md) space with
[open homeomorphism orbits](../properties/open-orbits.md) and
[unique sequential limits](../properties/unique-sequential-limits.md)
is [anticompact](../properties/anticompact.md).

## Proof

The isolated points form a closed set, since their complement
is a union of open orbits. A compact set therefore meets the
isolated part in a compact discrete set, which is finite.
It also contains
[only finitely many nonisolated points](nodec-unique-sequential-limits-compact-nonisolated.md). $\blacksquare$
