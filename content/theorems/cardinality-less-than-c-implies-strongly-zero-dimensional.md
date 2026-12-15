---
name: 'Spaces smaller than the continuum are strongly zero-dimensional'
kind: implication
hypotheses: [cardinality-less-than-c]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.StronglyZeroDimensionalSpace.of_small
---
## Statement

Every space of [cardinality less than $\mathfrak c$](../properties/cardinality-less-than-c.md)
is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Every real-valued function misses some value of $[0,5]$, since
the interval has cardinality $\mathfrak c$. Apply the
[clopen separation criterion](strongly-zero-dimensional-from-interval-omission.md). $\blacksquare$
