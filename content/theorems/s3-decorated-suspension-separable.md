---
name: "An $S_3$-decorated suspension is separable iff the space is"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: separable
status: lean
lean: TopologyByExample.OrdinalSumLeft.separableSpace_iff
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ is [separable](../properties/separable.md) if and only if $X$ is
separable.

## Proof

*If $X$ is separable.* Adding the five adjoined points to a countable dense subset of
$X$ gives a countable dense subset of $S_{S_3}(X)$.

*If $S_{S_3}(X)$ is separable.* Because $X$ is open in $S_{S_3}(X)$, intersecting a countable
dense subset of $S_{S_3}(X)$ with $X$ gives a countable dense subset of $X$. $\blacksquare$
