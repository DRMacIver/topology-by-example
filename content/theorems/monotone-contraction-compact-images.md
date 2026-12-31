---
name: 'Countably compact ccc images in semilocally contractible monotonically normal spaces'
kind: general
concerns:
  properties: [monotonically-normal, semilocally-contractible, countable-chain-condition, countably-compact, compact, second-countable]
status: lean
lean: TopologyByExample.MonotoneContraction.secondCountableImage
---
## Statement

Suppose $Y$ is [countably compact](../properties/countably-compact.md)
and satisfies the
[countable chain condition](../properties/countable-chain-condition.md).
Let $X$ be [semilocally contractible](../properties/semilocally-contractible.md)
and [monotonically normal](../properties/monotonically-normal.md). For
every continuous map $f:Y\to X$ the range $f(Y)$ is
[compact](../properties/compact.md) and
[second countable](../properties/second-countable.md).

## Proof

The range $Z=f(Y)$ inherits countable compactness and the countable
chain condition by continuity. It is monotonically normal as a
subspace of $X$, so it is
[hereditarily Lindelöf](monotonically-normal-countable-chain-condition-imply-hereditarily-lindelof.md).
Countable compactness and Lindelöfness together give compactness.

Apply the [theorem on compact second countable neighbourhoods](monotone-contraction-compact-neighbourhoods.md)
to the inclusion $Z\hookrightarrow X$. Take the interiors in $Z$ of
these neighbourhoods and choose a finite subcover. Each member is
open and second countable in its subspace topology. The union of the
corresponding countable bases is a countable base for $Z$.
$\blacksquare$
