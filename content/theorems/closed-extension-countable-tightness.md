---
name: Closed extensions and countable tightness
kind: transfer
operator: closed-extension
rule: iff-all
property: countable-tightness
status: lean
lean: TopologyByExample.GapTransfers.countablyTightSpace_closedExtension_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) of $X$ has [countable tightness](../properties/countable-tightness.md) if and only if $X$ does.

## Proof

$X$ embeds into its closed extension, reflecting countable tightness. Conversely, if a subset contains the dense adjoined point then that singleton already witnesses closure everywhere; otherwise the subset lies in the closed subspace $X$, where countable tightness of $X$ applies. $\blacksquare$
