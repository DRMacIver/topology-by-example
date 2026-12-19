---
name: Open components in $k_1$ F-spaces of cardinality below $2^{\mathfrak c}$
kind: implication
hypotheses: [f-space, k1-space, cardinality-less-than-2-to-c]
conclusion: open-components
status: lean
lean: TopologyByExample.FSpace.openComponents_of_kOne_small
---
## Statement

Let $X$ be an [F-space](../properties/f-space.md) and a
[$k_1$-space](../properties/k1-space.md) [of cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md).
Then $X$ has [open components](../properties/open-components.md).

## Proof

Under these hypotheses, [every cozero set is closed](f-space-k1-closed-cozeros.md).
The [clopen neighbourhood argument](closed-cozeros-k1-open-components.md)
therefore shows that each component is open. $\blacksquare$
