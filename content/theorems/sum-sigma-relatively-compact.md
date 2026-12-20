---
name: A disjoint sum is σ-relatively compact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: sigma-relatively-compact
axioms: []
status: lean
lean: TopologyByExample.SumMenger.sigma_relative_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[σ-relatively compact](../properties/sigma-relatively-compact.md) if and only if
both summands are σ-relatively compact.

## Proof

A space is σ-relatively compact if and only if it is Markov Menger,
by the [construction of the strategy](sigma-relatively-compact-implies-markov-menger.md)
and the [decomposition obtained from a strategy](markov-menger-implies-sigma-relatively-compact.md).
Apply this equivalence to both summands and to their sum, and use the
[sum theorem for Markov Menger spaces](sum-markov-menger.md). $\blacksquare$
