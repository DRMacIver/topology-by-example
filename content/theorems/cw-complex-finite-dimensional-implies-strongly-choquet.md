---
name: Finite-dimensional CW-complexes are strongly Choquet
kind: implication
hypotheses: [cw-complex, finite-dimensional]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.CWComplexes.stronglyChoquet
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[CW-complex](../properties/cw-complex.md) is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

CW-complexes are [paracompact](cw-complex-implies-paracompact.md)
and [Hausdorff](cw-complex-implies-t2.md), hence [normal](paracompact-t2-implies-normal.md)
and therefore regular.
Every nonempty closed subset has a
[relatively open piece with compact closure](cw-finite-dimensional-compact-pieces.md).
The [strategy from countably compact pieces](regular-countably-compact-pieces-strongly-choquet.md)
therefore applies. $\blacksquare$
