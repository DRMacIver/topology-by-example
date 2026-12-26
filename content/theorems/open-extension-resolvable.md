---
name: 'Resolvability of an open extension'
kind: transfer
operator: open-extension
rule: iff-all
property: resolvable
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.resolvable_iff
---
## Statement

For nonempty $X$, the [open extension](../operators/open-extension.md)
$X^{\triangledown}$ is [resolvable](../properties/resolvable.md) if and
only if $X$ is.

## Proof

The old space is open and dense in the extension. Two disjoint dense
subsets restrict to two disjoint dense subsets of an open subspace,
and two disjoint dense subsets of a dense subspace are dense in the
whole space. $\blacksquare$
