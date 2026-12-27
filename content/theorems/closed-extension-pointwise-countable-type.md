---
name: Pointwise countable type and the closed extension
kind: transfer
operator: closed-extension
rule: iff-all
property: pointwise-countable-type
status: lean
lean: TopologyByExample.ClosedExtension.pointwiseCountableType_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) of $X$
is [of pointwise countable type](../properties/pointwise-countable-type.md) if and only if $X$ is.

## Proof

*From the base to the extension.* At an original point take a compact set $L$ of
countable character in $X$ containing the point. An added point has an open
singleton, which is compact and has countable character.
The remainder consists of one point, so adjoining it to $L$ preserves
compactness.
The [outer base lemma](compact-countable-character-remainder.md)
gives countable character of the enlarged set in the extension.

*From the extension to the base.* The copy of $X$ is closed.
Apply the [proper map theorem](pointwise-countable-type-proper-preimages.md)
to its inclusion. $\blacksquare$
