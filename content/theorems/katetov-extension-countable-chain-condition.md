---
name: The countable chain condition in Katětov extensions
kind: transfer
operator: katetov-extension
rule: iff-all
property: countable-chain-condition
status: lean
lean: TopologyByExample.KatetovExtension.ccc_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$
satisfies the [countable chain condition](../properties/countable-chain-condition.md)
if and only if $X$ does.

## Proof

A disjoint family of nonempty open sets of $X$ gives one in the
extension because [$X$ is open](katetov-extension-embedding.md).
Conversely, intersect such a family in the extension with
[$X$, which is dense](katetov-extension-dense.md). The intersections
are nonempty and pairwise disjoint, so none coincide. $\blacksquare$
