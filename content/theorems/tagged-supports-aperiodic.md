---
name: Every punctured tagged complex has a homeomorphism without periodic points
kind: general
concerns: {properties: [homeomorphism-fixed-point-property, torsion-homeomorphism-group]}
status: lean
lean: TopologyByExample.Independence.Punctured.aperiodic
---
## Statement

Let $\mathcal C$ be any collection of finite subsets of $E$.
[Give each vertex countably many tags](ccc-complex-countable-copies.md)
and form the space of nonempty supports $S\subseteq E\times\mathbb N$
such that each finite subset of $\operatorname{pr}_1[S]$ belongs to
$\mathcal C$. In the product topology on characteristic functions,
this space admits an autohomeomorphism without periodic points.

## Proof

View each row as a sequence of bits. Apply
[successive differences](cantor-successive-differences.md) simultaneously
to every row. Each row transformation is a homeomorphism fixing the zero
sequence, so this product homeomorphism preserves the set of nonempty
rows in both directions. It therefore restricts to the stated subspace.
Every point has at least one nonempty row, and no positive iterate
returns that row to itself. $\blacksquare$
