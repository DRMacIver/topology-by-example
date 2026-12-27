---
name: An open extension has cardinality $2^{\mathfrak c}$ iff the original space does
kind: transfer
operator: open-extension
rule: iff-all
property: cardinality-2-to-c
status: lean
lean: TopologyByExample.OpenExtension.powerContinuum_iff
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ has
[cardinality $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md)
if and only if $X$ does.

## Proof

*From $X$ to the extension.* Adding one point preserves the infinite
cardinal $2^{\mathfrak c}$.

*From the extension to $X$.* If the extension has $2^{\mathfrak c}$
points then $X$ is infinite, so adjoining the point preserved its cardinality. $\blacksquare$
