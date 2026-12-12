---
name: A compact space with a KC square is Hausdorff
kind: implication
hypotheses: [compact, kc-square]
conclusion: t2
status: lean
lean: TopologyByExample.t2Space_of_compactSpace_of_kcSquare
---
## Statement

Every [compact](../properties/compact.md) space with a [KC square](../properties/kc-square.md)
is [Hausdorff](../properties/t2.md).

## Proof

The diagonal is compact as the continuous image of $X$, so it is closed in
$X \times X$. For distinct $x,y \in X$, a basic neighbourhood $U \times V$
of $(x,y)$ missing the diagonal gives disjoint neighbourhoods $U$ of $x$ and
$V$ of $y$. $\blacksquare$
