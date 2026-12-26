---
name: The mixed product of Todorčević’s pair has uncountable spread
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.not_countableSpread_prod
concerns:
  spaces: [todorcevic-left, todorcevic-right]
  operators: [product]
  properties: [countable-spread, hereditarily-separable]
---
## Statement

For the [left](../spaces/todorcevic-left/index.md) and [right](../spaces/todorcevic-right/index.md) factors $X,Y$ of Todorčević’s pair, $X\times Y$ [does not have countable spread](../properties/countable-spread.md).

## Proof

The [diagonal](todorcevic-pair-diagonal.md) is a discrete subspace of cardinality $\aleph_1$. $\blacksquare$

Consequently the product is not hereditarily separable, since [hereditary separability implies countable spread](hereditarily-separable-implies-countable-spread.md).
