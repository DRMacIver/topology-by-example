---
name: "Q-spaces contain no Cantor set"
kind: implication
hypotheses: [every-subset-gdelta]
conclusion: ~contains-cantor-set
status: lean
lean: TopologyByExample.EverySubsetGDelta.not_containsCantorSet
---
## Statement

No [Q-space](../properties/every-subset-gdelta.md) contains
a [Cantor set](../properties/contains-cantor-set.md).

## Proof

A Cantor copy would inherit the [Q-space property](continuous-injections-every-subset-gdelta.md).
It is compact Hausdorff and would therefore be
[countable](compact-t2-every-subset-gdelta-imply-countable.md),
contradicting its [cardinality](contains-cantor-set-cardinality.md). $\blacksquare$
