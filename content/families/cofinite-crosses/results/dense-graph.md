---
name: A dense graph missing a row
order: 5
status: lean
lean: TopologyByExample.CofiniteCross.dense_graph
---
## Statement

Some dense subset of $G(A,B)$ meets each column in at most one point
and misses a whole row.

## Proof

Take distinct row labels $b_0,b_1,\ldots$ and disjoint infinite sets
$E_1,E_2,\ldots$ of column labels. Use
$$
D=\bigcup_{n\geq 1} E_n\times\{b_n\}.
$$
Every nonempty open set meets cofinitely many rows, hence meets one of
the rows $b_n$ with $n\geq 1$. It contains cofinitely many points on
this row and therefore meets $D$. The disjointness of the $E_n$
ensures that no two points of $D$ share a column. $\blacksquare$
