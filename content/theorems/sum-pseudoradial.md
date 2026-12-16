---
name: 'A sum is pseudoradial iff both summands are'
kind: transfer
operator: sum
rule: iff-all
property: pseudoradial
status: lean
lean: TopologyByExample.pseudoradial_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is
[pseudoradial](../properties/pseudoradial.md) if and only if $X$ and $Y$
both are.

## Proof

Each summand is a [closed subspace](closed-subspace-pseudoradial.md),
giving one direction.

Conversely, suppose the summands are pseudoradial. A radially closed
set in the sum has radially closed traces on both summands, since
convergence in a summand gives convergence in the sum. Both traces
are therefore closed and so is their union. $\blacksquare$
