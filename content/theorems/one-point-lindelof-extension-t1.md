---
name: 'The $T_1$ property of a one-point Lindelöf extension'
kind: transfer
operator: one-point-lindelof-extension
rule: iff-all
property: t1
status: lean
lean: TopologyByExample.LindelofExtension.t1Space_iff
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md) $L(X)$ is
[$T_1$](../properties/t1.md) if and only if $X$ is $T_1$.

## Proof

The complement of the new point is open. The complement of an old point is open
exactly when it has open trace on $X$, since it already has finite complement. $\blacksquare$
