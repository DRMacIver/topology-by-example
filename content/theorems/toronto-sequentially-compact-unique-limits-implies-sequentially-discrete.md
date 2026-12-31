---
name: 'Sequentially compact Toronto spaces with unique sequential limits are sequentially discrete'
kind: implication
hypotheses: [toronto, sequentially-compact, unique-sequential-limits]
conclusion: sequentially-discrete
status: lean
lean: TopologyByExample.HalfLineBridges.Toronto.unique
---
## Statement

A [sequentially compact](../properties/sequentially-compact.md)
[Toronto space](../properties/toronto.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
is [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

Finite spaces with unique sequential limits are
[$T_1$](unique-sequential-limits-implies-t1.md) and thus discrete. In an infinite Toronto space $X$, deleting one point
$x$ leaves a space homeomorphic to $X$. If $u_n\to x$ with
infinitely many terms different from $x$, sequential compactness
of the punctured space gives a subsequence converging to some
$y\ne x$. This contradicts uniqueness of sequential limits.
$\blacksquare$

Such a space is in fact
[finite](sequentially-discrete-sequentially-compact-implies-finite.md).
