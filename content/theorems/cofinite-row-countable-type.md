---
name: Countable type and the cofinite row extension
kind: transfer
operator: cofinite-row
rule: iff-all
property: countable-type
status: lean
lean: TopologyByExample.CofiniteRow.countableType_iff
---
## Statement

The [cofinite row extension](../operators/cofinite-row.md) of $X$
is [of countable type](../properties/countable-type.md) if and only if $X$ is.

## Proof

*From the base to the extension.* Given a compact set of the extension, its trace on
the closed copy of $X$ is compact. Enlarge this trace to a compact set
$L$ of countable character in $X$.
If $X$ is empty the extension is discrete and every compact set is
itself open. Otherwise arrange that $L$ is nonempty by including a
fixed point of $X$ in the initial compact set if necessary.
The row converges to each point of $X$, so adjoining it to $L$
preserves compactness. Indeed, a cover member containing any point
of $L$ covers all but finitely many points of the row.
The [outer base lemma](compact-countable-character-remainder.md)
gives countable character of the enlarged set in the extension.

*From the extension to the base.* The copy of $X$ is closed.
Apply the [proper map theorem](countable-type-proper-preimages.md)
to its inclusion. $\blacksquare$
