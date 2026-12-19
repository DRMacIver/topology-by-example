---
name: Unique sequential limits give Hausdorffness in $W$-spaces
kind: implication
hypotheses: [w-space, unique-sequential-limits]
conclusion: t2
status: lean
lean: TopologyByExample.WSpace.hausdorff
---
## Statement

Every [$W$-space](../properties/w-space.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
is [Hausdorff](../properties/t2.md).

## Proof

Playing the two neighbourhood strategies in parallel makes the square
a $W$-space, so it is [Fréchet–Urysohn](w-space-implies-frechet-urysohn.md).
A sequence on the diagonal can only converge to a point on the diagonal,
by uniqueness of the limit of the common coordinate sequence. Thus the
diagonal is closed, which gives Hausdorffness. $\blacksquare$
