---
name: "Countable single-point indiscrete blow-up is limit point compact iff the space is"
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: limit-point-compact
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.limitPointCompact_iff
---
## Statement

The [countable single-point indiscrete blow-up](../operators/single-point-countable-blowup.md) $\operatorname{BlowUp}_1^{\aleph_0}(X)$ is [limit point compact](../properties/limit-point-compact.md) if and only if $X$ is.

## Proof

Every infinite subset of $\operatorname{BlowUp}_1^{\aleph_0}(X)$ either meets the embedded copy of $X$ infinitely (inheriting a limit point from $X$) or contains a point of the adjoined fibre, which has the base point $x_0$ as a limit point. Conversely, an infinite subset of $X$ omits at most one point $x_0$, and any limit point in $\operatorname{BlowUp}_1^{\aleph_0}(X)$ retracts to a limit point in $X$. $\blacksquare$
