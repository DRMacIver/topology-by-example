---
name: "Double-power-continuum single-point indiscrete blow-up is limit point compact iff the space is"
kind: transfer
operator: single-point-super-blowup
rule: iff-all
property: limit-point-compact
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.limitPointCompact_iff
---
## Statement

The [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md) $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ is [limit point compact](../properties/limit-point-compact.md) if and only if $X$ is.

## Proof

Every infinite subset of $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ either meets the embedded copy of $X$ infinitely (inheriting a limit point from $X$) or contains a point of the adjoined fibre, which has the base point $x_0$ as a limit point. Conversely, an infinite subset of $X$ omits at most one point $x_0$, and any limit point in $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ retracts to a limit point in $X$. $\blacksquare$
