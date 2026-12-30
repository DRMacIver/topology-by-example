---
name: 'Nullhomotopic injections of countably compact ccc spaces into monotonically normal spaces'
kind: general
concerns:
  properties: [monotonically-normal, countably-compact, countable-chain-condition, compact, second-countable]
status: lean
lean: TopologyByExample.MonotoneContraction.compact_domain
---
## Statement

Let $Y$ be [countably compact](../properties/countably-compact.md)
and satisfy the
[countable chain condition](../properties/countable-chain-condition.md).
If $e:Y\to X$ is a nullhomotopic continuous injection into a
[monotonically normal](../properties/monotonically-normal.md) space,
then $e$ is a closed embedding and $Y$ is
[compact](../properties/compact.md) and
[second countable](../properties/second-countable.md).

## Proof

The [theorem on nullhomotopic maps](monotone-contraction-nullhomotopic-range.md)
gives a compact second countable range. For any closed subset $C$ of
$Y$, its image $e(C)$ is countably compact. It is second countable as
a subspace of the range, so it is Lindelöf and therefore compact.
Since $X$ is Hausdorff, $e(C)$ is closed in $X$. Thus $e$ is a closed
embedding, making $Y$ homeomorphic to its range. $\blacksquare$
