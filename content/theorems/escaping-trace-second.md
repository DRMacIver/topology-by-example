---
name: 'Adapted extensions from countable bases'
kind: general
concerns:
  properties: [second-countable, separable, zero-dimensional, completely-regular]
status: lean
lean: TopologyByExample.EscapingTraces.choose_second
---
## Statement

Every nonempty [second countable](../properties/second-countable.md)
space admits an adapted
[trace extension with escaping ultrafilters](../families/escaping-trace-extensions/index.md)
using a countable base.

## Proof

A second countable space is
[separable](second-countable-implies-separable.md) and
$\aleph_0$ is [below the splitting number](bounding-dominating-splitting-numbers.md).
Apply the [small weight construction](escaping-trace-small.md). $\blacksquare$
