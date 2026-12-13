---
name: Open extensions and countable tightness
kind: transfer
operator: open-extension
rule: iff-all
property: countable-tightness
status: lean
lean: TopologyByExample.GapTransfers.countablyTightSpace_openExtension_iff
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ has [countable tightness](../properties/countable-tightness.md) if and only if $X$ does.

## Proof

$X$ embeds into its open extension, reflecting countable tightness. Conversely, the adjoined point lies in the closure of any nonempty set (hence of a singleton), while points of $X$ have $X$ as an open neighbourhood so their closures depend only on traces in $X$. $\blacksquare$
