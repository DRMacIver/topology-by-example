---
name: 'Adapted trace extensions under CH'
kind: general
concerns:
  properties: [weight-at-most-c, zero-dimensional, completely-regular]
axioms: [ch]
status: lean
lean: TopologyByExample.EscapingTraces.choose_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
Every nonempty space of [weight at most $\mathfrak c$](../properties/weight-at-most-c.md)
has an adapted [trace extension with escaping ultrafilters](../families/escaping-trace-extensions/index.md)
using a base on the original space of size at most $\mathfrak c$.

## Proof

Under CH the weight bound is $\aleph_1$.
The [simultaneous construction of traces and almost disjoint sets](escaping-trace-ch-coding.md)
works for any base of this size or smaller. Apply the
[adapted choice](escaping-trace-adapted.md). $\blacksquare$
