---
name: σ-discreteness of the closed extension
kind: transfer
operator: closed-extension
rule: iff-all
property: sigma-discrete
status: lean
lean: TopologyByExample.ClosedExtension.sigmaDiscrete_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is
[σ-discrete](../properties/sigma-discrete.md) if and only if $X$ is.

## Proof

*From $X$ to $X^+$.* A countable cover of $X$ by discrete subspaces
still consists of discrete subspaces in $X^+$, since
[$X$ has its original topology](closed-extension-closed-subspace.md)
as a subspace. Add the singleton of the new point to the cover.

*From $X^+$ to $X$.* Intersect a countable cover by discrete subspaces
with $X$. Each intersection is again discrete, and the intersections
cover $X$. $\blacksquare$
