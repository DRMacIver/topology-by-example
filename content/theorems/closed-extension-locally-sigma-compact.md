---
name: Local σ-compactness of a closed extension
kind: transfer
operator: closed-extension
rule: iff-all
property: locally-sigma-compact
status: lean
lean: TopologyByExample.ClosedExtension.locallySigmaCompact_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is
[locally σ-compact](../properties/locally-sigma-compact.md) if and
only if $X$ is.

## Proof

Write $p$ for the new point. Its open singleton is compact.
If $K$ is a σ-compact neighbourhood of $x$ in $X$, then
$K\cup\{p\}$ is a neighbourhood of $x$ in $X^+$.
A countable compact cover of $K$, together with $\{p\}$,
witnesses its σ-compactness.

Conversely, $X$ is [closed in its extension](closed-extension-closed-subspace.md)
and local σ-compactness [passes to closed subspaces](closed-subspace-locally-sigma-compact.md).
$\blacksquare$
