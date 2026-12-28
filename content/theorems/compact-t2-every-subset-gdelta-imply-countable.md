---
name: "Compact Hausdorff Q-spaces are countable"
kind: implication
hypotheses: [compact, t2, every-subset-gdelta]
conclusion: countable
status: lean
lean: TopologyByExample.EverySubsetGDelta.countable
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[Q-space](../properties/every-subset-gdelta.md) is
[countable](../properties/countable.md).

## Proof

It is [scattered](weakly-locally-compact-t2-every-subset-gdelta-imply-scattered.md)
and, since its points are $G_\delta$,
[first countable](weakly-locally-compact-t2-gdelta-points-implies-first-countable.md).
A first countable scattered compact Hausdorff space is
[countable](compact-t2-scattered-first-countable-implies-countable.md). $\blacksquare$
