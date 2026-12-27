---
name: The one-point compactification of Nyikos’s diamond Dowker space is zero-dimensional
kind: general
status: lean
axioms: [diamond]
lean: TopologyByExample.NyikosDowker.zeroDimensional_onePoint
concerns:
  spaces: [nyikos-diamond-dowker]
  operators: [one-point-compactification]
  properties: [zero-dimensional]
---
## Statement

Assume [diamond](../axioms/diamond.md). The
[one-point compactification](../operators/one-point-compactification.md)
of [Nyikos’s diamond Dowker space](../spaces/nyikos-diamond-dowker/index.md)
is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

The original space is [zero-dimensional](../spaces/nyikos-diamond-dowker/zero-dimensional.md)
and [weakly locally compact](../spaces/nyikos-diamond-dowker/weakly-locally-compact.md).
The [preservation theorem](one-point-compactification-zero-dimensional-weakly-locally-compact.md)
therefore gives a clopen base in the compactification. $\blacksquare$
