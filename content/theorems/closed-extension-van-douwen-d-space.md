---
name: A closed extension is a D-space iff the original space is
kind: transfer
operator: closed-extension
rule: iff-all
property: van-douwen-d-space
status: lean
lean: TopologyByExample.ClosedExtension.vanDouwenDSpace_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is a
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
if and only if $X$ is.

## Proof

As $X$ is [a closed subspace of the extension](closed-subspace-van-douwen-d-space.md),
it inherits the D-space property.

Conversely, suppose $X$ is a D-space. If $X$ is empty, the extension is
a singleton, which itself serves as a closed discrete kernel. Otherwise
restrict a neighbourhood assignment on $X^+$ to $X$ by taking traces.
Choose a closed discrete kernel $D$ for this assignment on $X$. It is
still closed and discrete in $X^+$ because $X$ is closed there. Its
original assigned sets cover $X$. At least one such set is needed, and
every nonempty open set contains the new point. Thus the original sets
cover the entire extension. $\blacksquare$
