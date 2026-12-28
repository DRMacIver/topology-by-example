---
name: Closed pseudocharacter for Lindelöf Hausdorff spaces of size ℵ₁ with a small diagonal
kind: implication
hypotheses: [lindelof, t2, small-diagonal, cardinality-aleph-one]
conclusion: countable-closed-pseudocharacter
status: lean
lean: TopologyByExample.SmallDiagonal.closed_of_aleph_one
---
## Statement

Every [Lindelöf](../properties/lindelof.md)
[Hausdorff](../properties/t2.md) space of
[size $\aleph_1$](../properties/cardinality-aleph-one.md)
with a [small diagonal](../properties/small-diagonal.md) has
[countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md).

## Proof

Apply the
[closed neighbourhood argument](small-diagonal-lindelof-closed-neighbourhoods.md)
at cardinality $\aleph_1$. $\blacksquare$
