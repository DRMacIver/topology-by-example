---
name: Isolated points and open extensions
kind: transfer
operator: open-extension
rule: iff-all
property: has-isolated-point
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.isolated_iff
---
## Statement

For nonempty $X$, the [open extension](../operators/open-extension.md) $X^{\triangledown}$ has [an isolated point](../properties/has-isolated-point.md) if and only if $X$ has an isolated point.

## Proof

An old singleton is open in the extension exactly when it is open in $X$. Since $X$ is nonempty, the new point is not isolated. $\blacksquare$
