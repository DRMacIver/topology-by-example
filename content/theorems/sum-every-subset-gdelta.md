---
name: "Disjoint sums and Q-spaces"
kind: transfer
operator: sum
rule: iff-all
property: every-subset-gdelta
status: lean
lean: TopologyByExample.EverySubsetGDelta.sum_iff
---
## Statement

A [disjoint sum](../operators/sum.md) is a [Q-space](../properties/every-subset-gdelta.md)
if and only if both summands are Q-spaces.

## Proof

Both inclusions are [continuous injections](continuous-injections-every-subset-gdelta.md),
giving necessity. The converse is the [sum theorem](every-subset-gdelta-topological-sums.md)
with two summands. $\blacksquare$
