---
name: "An asymmetric suspension is finite iff the space is"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: finite
status: lean
lean: TopologyByExample.OrdinalSumLeft.finite_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [finite](../properties/finite.md) if and only if $X$ is finite.

## Proof

$S_{\mathrm{asym}}(X)$ is obtained from $X$ by adjoining three points, so it is finite if and only if
$X$ is finite. $\blacksquare$
