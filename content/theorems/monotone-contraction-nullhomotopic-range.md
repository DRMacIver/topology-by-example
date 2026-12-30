---
name: 'Nullhomotopic maps from countably compact ccc spaces have compact second countable range in monotonically normal spaces'
kind: general
concerns:
  properties: [monotonically-normal, countably-compact, countable-chain-condition, compact, second-countable]
status: lean
lean: TopologyByExample.MonotoneContraction.compact_range
---
## Statement

Let $Y$ be [countably compact](../properties/countably-compact.md)
and satisfy the
[countable chain condition](../properties/countable-chain-condition.md).
If $e:Y\to X$ is a nullhomotopic continuous map into a
[monotonically normal](../properties/monotonically-normal.md) space,
then $e(Y)$ is [compact](../properties/compact.md) and
[second countable](../properties/second-countable.md).

## Proof

Apply the [countable network theorem](monotone-contraction-countable-network.md)
to the homotopy with parameter space $[0,1]$. A countable network makes
the range Lindelöf, since for each network member contained in some
element of an open cover one can select one such element. The range is
also countably compact by continuity, so it is compact. A compact
Hausdorff space with a countable network is
[second countable](compact-hausdorff-countable-network-second-countable.md).
$\blacksquare$
