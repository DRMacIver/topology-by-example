---
name: A single-point indiscrete blow-up is limit point compact iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: limit-point-compact
status: lean
lean: TopologyByExample.SinglePointBlowUp.limitPointCompact_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [is limit point compact](../properties/limit-point-compact.md) if and only if $X$ does.

## Proof

Adding a single duplicate point does not change whether infinite subsets possess accumulation points: given an infinite $S \subseteq X$, removing the blown-up point leaves an infinite set whose accumulation point in $\operatorname{BlowUp}_1(X)$ projects to an accumulation point of $S$ in $X$. $\blacksquare$
