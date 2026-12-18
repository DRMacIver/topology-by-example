---
name: "An asymmetric suspension is separable iff the space is"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: separable
status: lean
lean: TopologyByExample.OrdinalSumLeft.separableSpace_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [separable](../properties/separable.md) if and only if $X$ is
separable.

## Proof

*If $X$ is separable.* Adding the three adjoined points to a countable dense subset of
$X$ gives a countable dense subset of $S_{\mathrm{asym}}(X)$.

*If $S_{\mathrm{asym}}(X)$ is separable.* Because $X$ is open in $S_{\mathrm{asym}}(X)$, intersecting a countable
dense subset of $S_{\mathrm{asym}}(X)$ with $X$ gives a countable dense subset of $X$. $\blacksquare$
