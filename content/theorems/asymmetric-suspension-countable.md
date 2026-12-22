---
name: "An asymmetric suspension is countable iff the space is"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: countable
status: lean
lean: TopologyByExample.OrdinalSumLeft.countable_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [countable](../properties/countable.md) if and only if $X$ is
countable.

## Proof

$S_{\mathrm{asym}}(X)$ is obtained from $X$ by adjoining three points, so it is countable if and only
if $X$ is countable. $\blacksquare$
