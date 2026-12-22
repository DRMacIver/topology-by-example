---
name: Local compactness of private sequence extensions
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: locally-compact
status: lean
lean: TopologyByExample.FiniteLeafExtension.locallyCompact_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md)
is locally compact if and only if $X$ is locally compact.

## Proof

Suppose $X$ is locally compact. For an original point $x$ and a basic
neighbourhood $B(U,F)$ of $x$, take a compact neighbourhood $K$
of $x$ in $X$ contained in $U$. Then $E(K)\setminus F$ is a
neighbourhood of $x$ contained in $B(U,F)$ and is closed in the
[compact set $E(K)$](finite-leaf-extension-compact.md).
The added points are isolated. Conversely, intersect compact
neighbourhoods with the closed copy of $X$. $\blacksquare$
