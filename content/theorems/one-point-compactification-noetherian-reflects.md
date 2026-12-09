---
name: One-point compactification reflects Noetherianity
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.noetherian, arg1.noetherian]
status: lean
lean: TopologyByExample.onePoint_noetherianSpace_reflects
---
## Statement

If the one-point compactification $X^+$ is [Noetherian](../properties/noetherian.md), then so is $X$.

## Proof

Every subspace of a Noetherian space is Noetherian, and $X$ embeds as an open subspace of $X^+$. $\blacksquare$
