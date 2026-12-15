---
name: Strongly 2-homogeneous spaces failing T₁ are indiscrete
kind: implication
hypotheses: [strongly-2-homogeneous, ~t1]
conclusion: indiscrete
status: lean
lean: TopologyByExample.indiscrete_of_stronglyTwo_not_t1
---
## Statement

Every [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md)
space that fails [$T_1$](../properties/t1.md) is
[indiscrete](../properties/indiscrete.md).

## Proof

Since some singleton is not closed, there are distinct $a,b$ with
$b\in\overline{\{a\}}$. Every ordered pair of distinct points $(x,y)$
is the image of $(a,b)$ under a homeomorphism. Hence
$y\in\overline{\{x\}}$ for all $x,y$. Every nonempty open set
therefore contains every point. $\blacksquare$
