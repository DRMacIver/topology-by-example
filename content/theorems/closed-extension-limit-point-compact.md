---
name: A closed extension preserves limit-point compactness
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.limit-point-compact, result.limit-point-compact]
status: lean
lean: TopologyByExample.closedExtension_limitPointCompact
---
## Statement

If $X$ is [limit-point compact](../properties/limit-point-compact.md), then so is its closed extension $X^*$.

## Proof

Every infinite subset $S \subseteq X^*$ meets $X$ in an infinite subset $S \cap X$, which has an accumulation point in $X$ and therefore in $X^*$. $\blacksquare$
