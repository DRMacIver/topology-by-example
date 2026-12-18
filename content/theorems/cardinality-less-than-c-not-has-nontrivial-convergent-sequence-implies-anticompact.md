---
name: Small spaces without nontrivial convergent sequences are anticompact
kind: implication
hypotheses: [cardinality-less-than-c, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
status: lean
lean: TopologyByExample.CompactSplitting.anticompact
---
## Statement

A space of [cardinality less than the continuum](../properties/cardinality-less-than-c.md)
with [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [anticompact](../properties/anticompact.md).

## Proof

Suppose $K$ is an infinite compact subspace. It also has cardinality below
the continuum, so it is [sequentially compact](compact-cardinality-less-than-c-implies-sequentially-compact.md).
Choose an injective sequence in $K$ and take a convergent subsequence.
Its image under the inclusion is an injective convergent sequence in
the ambient space, a contradiction. $\blacksquare$
