---
name: 'Local charts in $\mathbb R$ on a disjoint sum'
kind: transfer
operator: sum
rule: iff-all
property: locally-one-euclidean
status: lean
lean: TopologyByExample.LocalModels.charts_sum_iff
---
## Statement

The sum $X\sqcup Y$ is [locally modelled on $\mathbb
R$](../properties/locally-one-euclidean.md) if and only if both summands are.

## Proof

Each summand is open, so a chart on either summand is a chart on the sum. Conversely,
restricting a chart on the sum to the summand containing its centre restricts its image
to an open subset of the model, giving a chart on that summand. $\blacksquare$
