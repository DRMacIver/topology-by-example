---
name: Countable type and the closed extension
kind: transfer
operator: closed-extension
rule: iff-all
property: countable-type
status: lean
lean: TopologyByExample.ClosedExtension.countableType_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) of $X$
is [of countable type](../properties/countable-type.md) if and only if $X$ is.

## Proof

*From the base to the extension.* Given a compact set of the extension, its trace on
the closed copy of $X$ is compact. Enlarge this trace to a compact set
$L$ of countable character in $X$.
The remainder consists of one point, so adjoining it to $L$ preserves
compactness.
The [outer base lemma](compact-countable-character-remainder.md)
gives countable character of the enlarged set in the extension.

*From the extension to the base.* The copy of $X$ is closed.
Apply the [proper map theorem](countable-type-proper-preimages.md)
to its inclusion. $\blacksquare$
