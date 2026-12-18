---
name: Weak local compactness in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: weakly-locally-compact
status: lean
lean: TopologyByExample.PrivateExtension.weaklyLocallyCompact_iff
---
## Statement

The [private extension](../operators/private-extension.md) is weakly locally compact
if and only if $X$ is weakly locally compact.

## Proof

At any original point, expand a compact neighbourhood
in $X$. This works because expansions of open sets form a basis there,
and [expansion preserves compactness](private-extension-compact.md).
Leaves have compact open singletons. Conversely, intersect compact
neighbourhoods with the closed copy of $X$. $\blacksquare$
