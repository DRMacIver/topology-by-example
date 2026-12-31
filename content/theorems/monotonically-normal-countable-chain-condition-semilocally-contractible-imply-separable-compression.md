---
name: 'Semilocally contractible monotonically normal ccc spaces have a separable metrizable compression'
kind: implication
hypotheses: [monotonically-normal, semilocally-contractible, countable-chain-condition]
conclusion: separable-compression
status: lean
lean: TopologyByExample.MonotoneContraction.separableCompression
---
## Statement

Every [semilocally contractible](../properties/semilocally-contractible.md)
[monotonically normal](../properties/monotonically-normal.md) space
satisfying the [countable chain condition](../properties/countable-chain-condition.md)
has a [separable metrizable compression](../properties/separable-compression.md).

## Proof

Apply the [compression theorem for continuous injections](monotone-contraction-countable-compression.md)
to the identity map. $\blacksquare$
