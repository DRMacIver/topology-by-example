---
name: Open components in $k_1$ F-spaces under complete normality
kind: implication
hypotheses: [f-space, k1-space, completely-normal]
conclusion: open-components
status: lean
lean: TopologyByExample.FSpace.openComponents_of_kOne_completelyNormal
---
## Statement

Let $X$ be an [F-space](../properties/f-space.md) and a
[$k_1$-space](../properties/k1-space.md) [that is completely normal](../properties/completely-normal.md).
Then $X$ has [open components](../properties/open-components.md).

## Proof

Under these hypotheses, [every cozero set is closed](f-space-k1-closed-cozeros.md).
The [clopen neighbourhood argument](closed-cozeros-k1-open-components.md)
therefore shows that each component is open. $\blacksquare$
