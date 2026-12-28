---
name: 'Adapted extensions below the splitting number'
kind: general
concerns:
  properties: [separable, zero-dimensional, completely-regular]
status: lean
lean: TopologyByExample.EscapingTraces.choose_small
---
## Statement

Every nonempty [separable](../properties/separable.md) space of weight
less than the [splitting number](bounding-dominating-splitting-numbers.md)
has an adapted [trace extension with escaping ultrafilters](../families/escaping-trace-extensions/index.md)
using a base on the original space of size at most its weight,
with weight taken to be at least $\aleph_0$.

## Proof

At this cardinal bound [a dense sequence supplies the data](escaping-trace-small-coding.md)
for every base. Apply the [simultaneous choice](escaping-trace-adapted.md). $\blacksquare$
