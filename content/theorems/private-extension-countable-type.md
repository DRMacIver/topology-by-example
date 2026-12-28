---
name: Countable type and the private extension
kind: transfer
operator: private-extension
rule: iff-all
property: countable-type
status: lean
lean: TopologyByExample.PrivateExtension.countableType_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
is [of countable type](../properties/countable-type.md) if and only if $X$ is.

## Proof

*From the base to the extension.* Let $p$ be the projection onto $X$.
For a compact set in the extension
enlarge its compact projection to a compact set $L$ of countable character in $X$.
Write $S$ for the intersection of all open neighbourhoods of $L$.
This is still compact, since finitely many members of any open cover of
$S$ cover $L$ and their union then contains $S$.

The preimage $p^{-1}(S)$ is compact. Indeed, finitely many members
of an open cover cover the original copy of $S$, and each such member
contains both leaves of every original point that it contains.
For the same reason an open set containing a fibre contains the
preimage of its own trace on $X$.
Thus the [outer base lemma](compact-countable-character-saturated-preimages.md)
shows that $p^{-1}(S)$ has countable character.
It contains the original compact set.

*From the extension to the base.* The copy of $X$ is closed, so the
[proper map theorem](countable-type-proper-preimages.md)
applies to its inclusion. $\blacksquare$
