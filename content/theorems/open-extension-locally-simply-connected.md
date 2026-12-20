---
name: An open extension is locally simply connected iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: locally-simply-connected
status: lean
lean: TopologyByExample.OpenExtension.localSimple_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$
is [locally simply connected](../properties/locally-simply-connected.md)
if and only if $X$ is locally simply connected.

## Proof

*If $X$ is locally simply connected.* The only neighbourhood of the
new point is the whole extension, which is
[contractible](open-extension-contractible.md) and hence simply
connected. For $x\in X$, intersect a given neighbourhood of $x$ with
$X$ and choose a simply connected open neighbourhood there. It is
open in the extension since [$X$ is open](open-extension-open-subspace.md).

*If the extension is locally simply connected.* Every open
neighbourhood in $X$ is open in the extension. A simply connected
open neighbourhood contained in it is also such a neighbourhood in
$X$. $\blacksquare$
