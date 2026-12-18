---
name: Local path connectedness in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: locally-path-connected
status: lean
lean: TopologyByExample.PrivateExtension.locallyPathConnected_iff
---
## Statement

The [private extension](../operators/private-extension.md) is locally path connected
if and only if $X$ is locally path connected.

## Proof

Expand a basis of path connected neighbourhoods at each original point.
These are still [path connected](private-extension-path-connected.md) after expansion,
and leaves have open singletons. Conversely, for $x\in X$ and any
neighbourhood $U$ of $x$ in $X$, project a path connected neighbourhood
of $x$ contained in $E(U)$. Its image is path connected and contains
its trace on $X$, a neighbourhood of $x$ in $X$. $\blacksquare$
