---
name: 'The one-sheet space is discrete'
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.discrete_zero
concerns:
  properties: [discrete]
---
## Statement

The [space $X_0$ on one sheet](../families/todorcevic-threshold/index.md) is [discrete](../properties/discrete.md).

## Proof

For $\alpha\ne\beta$ the colour reduced modulo one is always $0$. Thus the only point passing the test $t_\beta$ is $(0,\beta)$. The inverse image of $\{1\}$ under the test is open, so each singleton is open. $\blacksquare$
