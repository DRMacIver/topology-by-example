---
name: Size of a Hausdorff space with a Lindelöf deleted square
kind: implication
hypotheses: [lindelof-deleted-square, t2]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.LindelofDeletedSquare.cardinalityAtMostContinuum
---
## Statement

Every [Hausdorff](../properties/t2.md) space with a
[Lindelöf deleted square](../properties/lindelof-deleted-square.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Take a [countable separating family](lindelof-deleted-square-separating.md)
$\mathcal S$ of open sets. For $x\ne y$, some member contains $x$
and misses $y$. Thus $x\mapsto\{U\in\mathcal S:x\in U\}$ is an
injection into $\mathcal P(\mathcal S)$, a set of size at most
$2^{\aleph_0}$. $\blacksquare$
