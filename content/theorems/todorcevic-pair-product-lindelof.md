---
name: The mixed product of Todorčević’s pair is not Lindelöf
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.not_lindelof_prod
concerns:
  spaces: [todorcevic-left, todorcevic-right]
  operators: [product]
  properties: [lindelof, countable-extent]
---
## Statement

For the [left](../spaces/todorcevic-left/index.md) and [right](../spaces/todorcevic-right/index.md) factors $X,Y$ of Todorčević’s pair, $X\times Y$ is [not Lindelöf](../properties/lindelof.md).

## Proof

The [diagonal](todorcevic-pair-diagonal.md) is closed, discrete and uncountable. For each of its points choose an open rectangle meeting the diagonal only at that point. These rectangles and the open complement of the diagonal cover $X\times Y$, and every rectangle is needed to cover its point. Thus no countable subfamily covers the product. $\blacksquare$
