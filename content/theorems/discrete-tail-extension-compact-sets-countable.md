---
name: Countability of compact sets in discrete tail extensions
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: compact-sets-countable
status: lean
lean: TopologyByExample.DiscreteTailExtension.compactSetsCountable_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md) of $X$
has [only countable compact subsets](../properties/compact-sets-countable.md)
if and only if $X$ does.

## Proof

Every compact subset of the extension projects to a compact subset
of $X$. If this image is countable then so is its preimage, since
each fibre consists of a root and its sequence of leaves. Conversely,
each compact subset of $X$ remains compact in the extension.
$\blacksquare$
