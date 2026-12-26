---
name: Under CH, symmetrizable spaces of weight at most continuum have at most continuum many points
kind: implication
hypotheses: [symmetrizable, weight-at-most-c]
conclusion: cardinality-at-most-c
axioms: [ch]
status: lean
lean: TopologyByExample.Develop.cardinal_le_continuum_of_weight_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). A
[symmetrizable](../properties/symmetrizable.md) space of
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md)
has [at most $\mathfrak c$ points](../properties/cardinality-at-most-c.md).

## Proof

The given basis has cardinality at most $\mathfrak c=\aleph_1$.
Apply the [cardinality bound for a small basis](symmetrizable-small-basis-cardinality.md).
$\blacksquare$
