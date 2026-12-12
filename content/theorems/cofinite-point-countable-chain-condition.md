---
name: The countable chain condition of a cofinite-point extension
kind: transfer
operator: cofinite-point
rule: iff-all
property: countable-chain-condition
status: lean
lean: TopologyByExample.CofinitePoint.ccc_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ satisfies the [countable chain condition](../properties/countable-chain-condition.md) if and only if $X$ does.

## Proof

Disjoint open sets of $X$ remain disjoint and open in the extension. Conversely, in a disjoint family of nonempty open sets of the extension, all but at most one have nonempty traces on $X$. Those traces are distinct, disjoint and open. $\blacksquare$
