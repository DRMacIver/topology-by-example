---
name: 'The initial Franklin–Rajagopalan space as an ordinal trace extension'
kind: general
concerns:
  properties: [countably-compact, pseudocompact]
status: lean
lean: TopologyByExample.CompactTraces.initial_extension
---
## Statement

The [initial part of the Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-initial/index.md)
is homeomorphic to an [ordinal trace extension](../families/ordinal-trace-extensions/index.md)
with $K_\alpha=[0,\alpha]$ whose traces are hitting if and only if
[$\mathfrak t=\aleph_1$](../axioms/tower-number-aleph-one.md).

## Proof

This space is [Hausdorff](../spaces/franklin-rajagopalan-initial/t2.md)
and [weakly locally compact](../spaces/franklin-rajagopalan-initial/weakly-locally-compact.md),
hence locally compact. Its isolated integers are
[dense](../spaces/franklin-rajagopalan-initial/separable.md)
and the [remainder is $\omega_1$](../spaces/franklin-rajagopalan-initial/results/indices-closed-copy-of-omega-one.md).
Thus [reconstruction](ordinal-trace-ordinary-remainder.md) applies.

For these patches hitting is equivalent to
[countable compactness](../families/ordinal-trace-extensions/results/countably-compact.md).
Use the [countable compactness criterion](../spaces/franklin-rajagopalan-initial/countably-compact.md)
for the initial part. $\blacksquare$
