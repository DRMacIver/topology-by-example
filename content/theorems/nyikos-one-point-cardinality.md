---
name: Cardinality of the one-point compactification of Nyikos’s diamond Dowker space
kind: general
status: lean
axioms: [diamond]
lean: TopologyByExample.NyikosDowker.cardinal_onePoint
concerns:
  spaces: [nyikos-diamond-dowker]
  operators: [one-point-compactification]
---
## Statement

Assume [diamond](../axioms/diamond.md). The
[one-point compactification](../operators/one-point-compactification.md)
of [Nyikos’s diamond Dowker space](../spaces/nyikos-diamond-dowker/index.md)
has cardinality $\aleph_1$.

## Proof

The underlying set $\omega_1\times\mathbb N$ of the original space
[has size $\aleph_1$](../spaces/nyikos-diamond-dowker/results/cardinality.md).
Adjoining a single point preserves this infinite cardinality. $\blacksquare$
