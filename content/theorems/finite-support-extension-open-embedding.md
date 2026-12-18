---
name: The original space is open in its finite support extension
kind: general
concerns:
  operators: [finite-support-extension]
status: lean
lean: TopologyByExample.FiniteSupportExtension.isOpenEmbedding_base
---
## Statement

The inclusion of $X$ into its
[finite support extension](../operators/finite-support-extension.md)
is an open embedding.

## Proof

The trace on $X$ of each open set is open by definition. Conversely,
every open set of $X$ remains open since it contains no vertices.
$\blacksquare$
