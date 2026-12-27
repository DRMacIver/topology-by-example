---
name: Pointwise countable type and the cofinite layer extension
kind: transfer
operator: cofinite-layer
rule: iff-all
property: pointwise-countable-type
status: lean
lean: TopologyByExample.CofiniteLayer.pointwiseCountableType_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) of $X$
is [of pointwise countable type](../properties/pointwise-countable-type.md) if and only if $X$ is.

## Proof

*From the base to the extension.* At an original point take a compact set $L$ of
countable character in $X$ containing the point. An added point belongs to
the compact open cofinite layer, which itself has countable character.
The remainder has the cofinite topology and is compact, so adjoining
it to $L$ preserves compactness.
The [outer base lemma](compact-countable-character-remainder.md)
gives countable character of the enlarged set in the extension.

*From the extension to the base.* The copy of $X$ is closed.
Apply the [proper map theorem](pointwise-countable-type-proper-preimages.md)
to its inclusion. $\blacksquare$
