---
name: 'A dense compact set from countable $\pi$-weight'
kind: general
concerns:
  properties: [compact-bounded, countable-pi-weight]
status: lean
lean: TopologyByExample.CompactBoundedSpace.compact_dense
---
## Statement

Every [compact-bounded](../properties/compact-bounded.md) space of
[countable $\pi$-weight](../properties/countable-pi-weight.md)
has a dense compact subset.

## Proof

The empty set works in the empty space. Otherwise list the members
of a countable $\pi$-base as a sequence, allowing repetitions. A compact
set meeting each member meets every nonempty open set, so is dense. $\blacksquare$
