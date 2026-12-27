---
name: Small σ-compact Hausdorff spaces are functionally countable
kind: implication
hypotheses: [sigma-compact, t2, cardinality-less-than-c]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.of_sigmaCompact_small
---
## Statement

A [σ-compact](../properties/sigma-compact.md) [Hausdorff](../properties/t2.md)
space of [size less than the continuum](../properties/cardinality-less-than-c.md)
is [functionally countable](../properties/functionally-countable.md).

## Proof

Cover the space by countably many compact sets. Each one is
[scattered by its size](compact-t2-not-scattered-implies-not-card-lt-c.md)
and therefore [functionally countable](sigma-compact-scattered-implies-functionally-countable.md).
Apply [preservation by countable unions](functionally-countable-countable-covers.md). $\blacksquare$
