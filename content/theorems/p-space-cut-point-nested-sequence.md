---
name: Nested closed sets in a cut-point P-space
kind: general
concerns:
  properties: [p-space, cut-point-space]
status: lean
lean: TopologyByExample.CutPointSpace.escaping_of_pSpace
---
## Statement

A [cut-point space](../properties/cut-point-space.md) which is a
[$P$-space](../properties/p-space.md) has a sequence $(F_n)$ of
closed sets with nonempty interiors and empty intersection, such that
$F_{n+1}\subseteq\operatorname{int}F_n$ for each $n$.

## Proof

Take a strictly decreasing sequence from the
[chain of closed sides](cut-point-space-disjoint-bands.md). Each side
lies in the interior of every strictly larger one. Consequently
$$\bigcap_n F_n=\bigcap_n\operatorname{int} F_n.$$
This set is closed by the first expression and open by the second
since the space is a $P$-space. It is proper by strict decrease,
so connectedness forces it to be empty. $\blacksquare$
