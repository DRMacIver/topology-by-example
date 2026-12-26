---
name: Countable type and the cofinite layer extension
kind: transfer
operator: cofinite-layer
rule: iff-all
property: countable-type
status: lean
lean: TopologyByExample.CofiniteLayer.countableType_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) of $X$
is [of countable type](../properties/countable-type.md) if and only if $X$ is.

## Proof

*From the base to the extension.* Given a compact set of the extension, its trace on
the closed copy of $X$ is compact. Enlarge this trace to a compact set
$L$ of countable character in $X$.
The remainder has the cofinite topology and is compact, so adjoining
it to $L$ preserves compactness.
The [outer base lemma](compact-countable-character-remainder.md)
gives countable character of the enlarged set in the extension.

*From the extension to the base.* The copy of $X$ is closed.
Apply the [proper map theorem](countable-type-proper-preimages.md)
to its inclusion. $\blacksquare$
