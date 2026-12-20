---
name: Open components in $k_1$ F-spaces under pseudoradiality
kind: implication
hypotheses: [f-space, k1-space, pseudoradial]
conclusion: open-components
status: lean
lean: TopologyByExample.FSpace.openComponents_of_kOne_pseudoradial
lean_proof: "@TopologyByExample.FSpace.openComponents_of_kOne_pseudoradial X t h1 h2 h3"
---
## Statement

Let $X$ be an [F-space](../properties/f-space.md) and a
[$k_1$-space](../properties/k1-space.md) [that is pseudoradial](../properties/pseudoradial.md).
Then $X$ has [open components](../properties/open-components.md).

## Proof

Under these hypotheses, [every cozero set is closed](pseudoradial-f-space-closed-cozeros.md).
The [clopen neighbourhood argument](closed-cozeros-k1-open-components.md)
therefore shows that each component is open. $\blacksquare$
