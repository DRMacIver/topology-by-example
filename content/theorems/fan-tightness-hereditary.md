---
name: Countable fan tightness and its strong form pass to subspaces
kind: general
concerns:
  properties: [countable-fan-tightness, countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.FanTightness.of_isEmbedding
---
## Statement

Every subspace of a space with [countable fan tightness](../properties/countable-fan-tightness.md)
has countable fan tightness. The same holds for
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

If $x$ belongs to a subspace $Y$ of $X$, then for $A\subseteq Y$
the condition $x\in\overline A$ is the same in $X$ and $Y$.
Apply this first to every set in the sequence, make the selections
in $X$ and apply it again to their union. $\blacksquare$
