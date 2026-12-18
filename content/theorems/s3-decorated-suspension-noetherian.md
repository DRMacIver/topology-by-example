---
name: "An $S_3$-decorated suspension is Noetherian iff the space is"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: noetherian
status: lean
lean: TopologyByExample.OrdinalSumLeft.noetherianSpace_iff
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ is [Noetherian](../properties/noetherian.md) if and only if $X$ is
Noetherian.

## Proof

A space is Noetherian if and only if every subset is compact.

*If $X$ is Noetherian.* Every subset of $S_{S_3}(X)$ is the union of its intersection with $X$
(compact in $X$, hence in $S_{S_3}(X)$) and a finite subset of the five adjoined points.

*If $S_{S_3}(X)$ is Noetherian.* Every subset of $X$ is compact in $S_{S_3}(X)$, hence compact in
the subspace $X$. $\blacksquare$
