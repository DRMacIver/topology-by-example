---
name: An open extension preserves hereditary paracompactness
kind: transfer
operator: open-extension
clauses:
  - [~arg1.hereditarily-paracompact, result.hereditarily-paracompact]
status: lean
lean: TopologyByExample.openExtension_hereditarilyParacompactSpace
---
## Statement

If $X$ is [hereditarily paracompact](../properties/hereditarily-paracompact.md), then so is $X^{\triangledown}$.

## Proof

Let $S \subseteq X^{\triangledown}$ be any subspace. If $S$ contains the adjoined top point $p$, then the only open subset of $S$ containing $p$ is $S$ itself, so $S$ is compact and hence paracompact. Otherwise $S$ lies inside the open subspace $X$, which is homeomorphic to a subspace of $X$ and therefore paracompact by hypothesis. $\blacksquare$
