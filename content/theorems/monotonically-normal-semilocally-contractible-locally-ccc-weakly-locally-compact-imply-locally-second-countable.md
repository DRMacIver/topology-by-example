---
name: 'Local second countability from compact neighbourhoods and semilocal contractions'
kind: implication
hypotheses: [monotonically-normal, semilocally-contractible, locally-ccc, weakly-locally-compact]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.MonotoneContraction.locallySecond_of_local
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[locally ccc](../properties/locally-ccc.md)
[semilocally contractible](../properties/semilocally-contractible.md)
[monotonically normal](../properties/monotonically-normal.md) space is
[locally second countable](../properties/locally-second-countable.md).

## Proof

The space is regular by monotone normality and each point has a compact,
hence countably compact, neighbourhood. Apply the
[theorem on compact second countable neighbourhoods](monotone-contraction-compact-neighbourhoods.md)
to the identity map. $\blacksquare$
