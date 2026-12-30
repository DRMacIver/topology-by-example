---
name: 'Compact neighbourhoods from countable compactness and semilocal contractions'
kind: implication
hypotheses: [monotonically-normal, semilocally-contractible, locally-ccc, countably-compact]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.MonotoneContraction.weaklyLocallyCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[locally ccc](../properties/locally-ccc.md)
[semilocally contractible](../properties/semilocally-contractible.md)
[monotonically normal](../properties/monotonically-normal.md) space is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Monotone normality implies regularity. Taking the whole space as a
countably compact neighbourhood of each point, apply the
[theorem on compact second countable neighbourhoods](monotone-contraction-compact-neighbourhoods.md)
to the identity map. $\blacksquare$
