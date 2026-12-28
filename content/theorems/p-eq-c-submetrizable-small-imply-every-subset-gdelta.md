---
name: 'Small submetrizable spaces are Q-spaces when $\mathfrak p=\mathfrak c$'
kind: implication
hypotheses: [submetrizable, cardinality-less-than-c]
conclusion: every-subset-gdelta
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.EverySubsetGDelta.of_small_submetrizable
---
## Statement

Suppose [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Every [submetrizable](../properties/submetrizable.md) space of
[size less than $\mathfrak c$](../properties/cardinality-less-than-c.md)
is a [Q-space](../properties/every-subset-gdelta.md).

## Proof

The [density is at most $\mathfrak c$](cardinality-at-most-c-implies-density-at-most-c.md),
so there is a [coarser separable metrizable topology](submetrizable-density-at-most-c-implies-separable-compression.md).
It is [second countable](separable-metrizable-implies-second-countable.md)
and $T_1$, so [every subset is $G_\delta$ in that topology](p-eq-c-second-countable-t1-small-imply-every-subset-gdelta.md).
The same intersections of open sets work in the original topology.
$\blacksquare$
