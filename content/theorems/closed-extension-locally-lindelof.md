---
name: Local Lindelöfness of a closed extension
kind: transfer
operator: closed-extension
rule: iff-all
property: locally-lindelof
status: lean
lean: TopologyByExample.ClosedExtension.locallyLindelof_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is
[locally Lindelöf](../properties/locally-lindelof.md) if and only if
$X$ is.

## Proof

Write $p$ for the new point. Its open singleton is Lindelöf.
If $K$ is a Lindelöf neighbourhood of $x$ in $X$, then
$K\cup\{p\}$ is a Lindelöf neighbourhood of $x$ in $X^+$.
Indeed, adjoining $p$ to an open set $U$ of $X$ with $x\in U\subseteq K$
gives an open set in the extension, and adding one point to a
Lindelöf subspace preserves Lindelöfness.

Conversely, $X$ is [closed in its extension](closed-extension-closed-subspace.md)
and local Lindelöfness [passes to closed subspaces](closed-subspace-locally-lindelof.md).
$\blacksquare$
