---
name: "The asymmetric suspension of a nonempty space has an isolated point iff the space does"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: has-isolated-point
conditions: [arg1.nonempty]
forward_lean: TopologyByExample.OrdinalSumLeft.hasIsolatedPoint_of
status: lean
lean: TopologyByExample.OrdinalSumLeft.hasIsolatedPoint_iff
---
## Statement

If $X$ has an [isolated point](../properties/has-isolated-point.md), then so does
[asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$. Conversely, if $X$ is nonempty and $S_{\mathrm{asym}}(X)$ has an isolated point, then
$X$ has an isolated point.

## Proof

*If $X$ has an isolated point.* Because $X$ is open in $S_{\mathrm{asym}}(X)$, any isolated point of
$X$ remains isolated in $S_{\mathrm{asym}}(X)$.

*If $X$ is nonempty and $S_{\mathrm{asym}}(X)$ has an isolated point.* Every open set containing an
adjoined point contains all of $X$, so no adjoined point can be isolated when $X$ is
nonempty. Thus any isolated point lies in $X$ and is isolated in $X$. $\blacksquare$
