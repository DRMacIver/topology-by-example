---
name: Open components in compactly generated F-spaces omitting $\beta\mathbb N$
kind: implication
hypotheses: [f-space, k2-space, ~contains-beta-nat]
conclusion: open-components
status: lean
lean: TopologyByExample.FSpace.openComponents_of_kTwo
---
## Statement

Let $X$ be a [compactly generated](../properties/k2-space.md)
[F-space](../properties/f-space.md) containing
[no copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).
Then $X$ has [open components](../properties/open-components.md).

## Proof

Under these hypotheses, [every cozero set is closed](f-space-k2-closed-cozeros.md).
A compactly generated space is [compactly coherent](k2-space-implies-k1-space.md).
The [clopen neighbourhood argument](closed-cozeros-k1-open-components.md)
therefore shows that each component is open. $\blacksquare$
