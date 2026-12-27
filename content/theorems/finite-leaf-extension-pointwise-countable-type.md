---
name: Pointwise countable type and the private sequence extension
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: pointwise-countable-type
status: lean
lean: TopologyByExample.FiniteLeafExtension.pointwiseCountableType_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) of $X$
is [of pointwise countable type](../properties/pointwise-countable-type.md) if and only if $X$ is.

## Proof

*From the base to the extension.* Let $p$ be the projection onto $X$.
For a point in the extension
take a compact set $L$ of countable character in $X$ through its projection.
Write $S$ for the intersection of all open neighbourhoods of $L$.
This is still compact, since finitely many members of any open cover of
$S$ cover $L$ and their union then contains $S$.

The [compactness argument](finite-leaf-extension-compact.md) shows that
$p^{-1}(S)$ is compact. By the description of basic neighbourhoods, an
open set containing a fibre contains the preimage of a neighbourhood
of the corresponding point apart from finitely many leaves.
Thus the [outer base lemma](compact-countable-character-saturated-preimages.md)
shows that $p^{-1}(S)$ has countable character.
It contains the given point.

*From the extension to the base.* The copy of $X$ is closed, so the
[proper map theorem](pointwise-countable-type-proper-preimages.md)
applies to its inclusion. $\blacksquare$
