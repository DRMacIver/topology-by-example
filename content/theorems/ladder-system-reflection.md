---
name: 'Failure of reflection of point-countable bases'
kind: general
concerns:
  properties: [moore-space, metrizable, meta-lindelof, pseudonormal, locally-countable, locally-compact]
axioms: [square-omega-one]
status: lean
lean: TopologyByExample.LadderSystems.square_reflection_failure
---
## Statement

Assume [closure-free square](../axioms/square-omega-one.md).
There is a [ranked ladder space](../spaces/ladder-system-square/index.md)
of size $\aleph_2$ all of whose subspaces of size at most $\aleph_1$
have point-countable bases although the space itself has none.
This example is a locally compact, locally countable, pseudonormal
Moore space.

## Proof

Choose [stationarily many tips](ladder-system-square-set.md)
below $\omega_2$ with disjoint tails available on each bounded
initial family. Take [ranked ladders](ladder-system-ordinals.md).
There are $\aleph_2$ nodes and at most $\aleph_2$ tips, so the
[cardinality](../families/ladder-systems/results/cardinality.md)
is $\aleph_2$.

The grading gives a [Moore space](../families/ladder-systems/values/moore-space.md).
All ladder spaces are [locally compact](../families/ladder-systems/values/locally-compact.md)
and [locally countable](../families/ladder-systems/values/locally-countable.md).
The [screening argument](ladder-system-screening.md) gives
pseudonormality. All subspaces of size at most $\aleph_1$
[have point-countable bases](ladder-system-bounds.md),
while [stationarity](ladder-system-stationarity.md) precludes
one for the whole space. $\blacksquare$
