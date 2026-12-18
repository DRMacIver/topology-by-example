---
name: First countability in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: first-countable
status: lean
lean: TopologyByExample.PrivateExtension.firstCountable_iff
---
## Statement

The [private extension](../operators/private-extension.md) is first countable
if and only if $X$ is first countable.

## Proof

Expanding a countable neighbourhood basis at $x$ gives such a basis
at $x$ in the extension. Each leaf has an open singleton. Conversely,
restrict a countable basis to the original subspace. $\blacksquare$
