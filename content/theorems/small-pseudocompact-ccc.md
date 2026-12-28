---
name: 'Compactness of ccc pseudocompact spaces below $\mathfrak p$'
kind: general
concerns:
  properties: [pseudocompact, completely-regular, countable-chain-condition, compact]
status: lean
lean: TopologyByExample.SmallPseudocompact.compact_of_ccc
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md)
and [pseudocompact](../properties/pseudocompact.md), and satisfy
the [countable chain condition](../properties/countable-chain-condition.md).
If its cardinality is below the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md),
then $X$ is [compact](../properties/compact.md).

## Proof

Pass to the [Kolmogorov quotient](../operators/kolmogorov-quotient.md).
This preserves [complete regularity](kolmogorov-quotient-completely-regular.md),
[pseudocompactness](kolmogorov-quotient-pseudocompact.md)
and the [countable chain condition](kolmogorov-quotient-countable-chain-condition.md).
Cardinality does not increase.

The quotient is [functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md).
Since $\mathfrak p\le\mathfrak c$, the
[small cardinality theorem](functionally-hausdorff-pseudocompact-cardinality-less-than-c-implies-scattered.md)
makes it scattered. It follows that it is
[separable](scattered-ccc-implies-separable.md) and has
[countable $\pi$-weight](scattered-separable-implies-countable-pi-weight.md).
Apply the [compactness bound at countable $\pi$-weight](small-pseudocompact-pi-weight.md)
and [pull compactness back](kolmogorov-quotient-compact.md). $\blacksquare$
