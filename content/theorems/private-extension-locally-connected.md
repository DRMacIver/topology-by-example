---
name: Local connectedness in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: locally-connected
status: lean
lean: TopologyByExample.PrivateExtension.locallyConnected_iff
---
## Statement

The [private extension](../operators/private-extension.md) is locally connected
if and only if $X$ is locally connected.

## Proof

Expand a basis of connected neighbourhoods at each original point.
These are still [connected](private-extension-connected.md) after expansion,
and leaves have open singletons. Conversely, for $x\in X$ and any
neighbourhood $U$ of $x$ in $X$, project a connected neighbourhood
of $x$ contained in $E(U)$. Its image is connected and contains
its trace on $X$, a neighbourhood of $x$ in $X$. $\blacksquare$
