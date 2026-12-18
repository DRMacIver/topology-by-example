---
name: Local compactness in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: locally-compact
status: lean
lean: TopologyByExample.PrivateExtension.locallyCompact_iff
---
## Statement

The [private extension](../operators/private-extension.md) is locally compact
if and only if $X$ is locally compact.

## Proof

At any original point, expand a basis of compact neighbourhoods
in $X$. This works because expansions of open sets form a basis there,
and [expansion preserves compactness](private-extension-compact.md).
Leaves have compact open singletons. Conversely, intersect compact
neighbourhoods with the closed copy of $X$. $\blacksquare$
