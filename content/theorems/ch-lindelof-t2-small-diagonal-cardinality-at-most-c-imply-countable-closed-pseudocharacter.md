---
name: Closed pseudocharacter for Lindelöf Hausdorff spaces under CH with a small diagonal
kind: implication
axioms: [ch]
hypotheses: [lindelof, t2, small-diagonal, cardinality-at-most-c]
conclusion: countable-closed-pseudocharacter
status: lean
lean: TopologyByExample.SmallDiagonal.closed_of_ch
---
## Statement

Assume [CH](../axioms/ch.md). Every [Lindelöf](../properties/lindelof.md)
[Hausdorff](../properties/t2.md) space of
[size at most the continuum](../properties/cardinality-at-most-c.md)
with a [small diagonal](../properties/small-diagonal.md) has
[countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md).

## Proof

By CH the space has size at most $\aleph_1$. Apply the
[closed neighbourhood argument](small-diagonal-lindelof-closed-neighbourhoods.md)
with this bound. $\blacksquare$
