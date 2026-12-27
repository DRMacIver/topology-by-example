---
name: "Compact subsets of Hausdorff Q-spaces"
kind: implication
hypotheses: [t2, every-subset-gdelta]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.EverySubsetGDelta.compactSetsCountable
---
## Statement

A [Hausdorff](../properties/t2.md) [Q-space](../properties/every-subset-gdelta.md)
has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Each compact subset inherits [the Q-space property](continuous-injections-every-subset-gdelta.md)
and is Hausdorff, so it is
[countable](compact-t2-every-subset-gdelta-imply-countable.md). $\blacksquare$
