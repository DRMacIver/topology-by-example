---
name: Sequential Knaster–Kuratowski bouquets
kind: transfer
operator: knaster-bouquet
clauses: [[~arg1.regular, ~arg1.sequentially-compact, ~arg1.sequential, result.sequential]]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.sequential
lean_proof: "fun h₁ h₂ h₃ ↦ TopologyByExample.KnasterDowkerBouquet.sequential"
---
## Statement

The [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) over a
[regular](../properties/regular.md), [sequentially compact](../properties/sequentially-compact.md)
[sequential](../properties/sequential.md) space is sequential.

## Proof

Let $S$ be sequentially closed in the bouquet. Its trace on the base is
sequentially closed, hence closed in the base. Any point of $\overline S$
away from the base belongs to $S$ by first countability at that point.

Take a base point $x\in\overline S$ and a closed neighbourhood $K$ of $x$
in the base. For each positive integer $n$ choose a point of $S$ within
distance $1/n$ of a foot in $K$. This is possible because the collar of
width $1/n$ over the interior of $K$ is a neighbourhood of $x$.
By sequential compactness a subsequence of the feet converges to some
$y\in K$. The corresponding subsequence of points of $S$ converges to
$y$ in the bouquet, so $y\in S$. Thus every closed neighbourhood of $x$
in the base meets the trace of $S$. Regularity and closedness of the trace
give $x\in S$. $\blacksquare$
