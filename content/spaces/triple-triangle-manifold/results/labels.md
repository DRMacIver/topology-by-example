---
name: Two independent permutation labels
order: 1
status: lean
lean: TopologyByExample.TriangleGroups.Trifold.labels
---
## Statement

The permutations $A,C$ in the [definition](../index.md) give a
surjection $\mu\colon D'\to A_{17}$ with rotation orders $3,7,13$.
The map $(\mu,\sigma)\colon D'\to A_{17}\times A_{17}$ is onto.

## Proof

The permutations are even, have orders three and seven, and
$AC$ has one thirteen-cycle and four fixed letters. This gives
a homomorphism by the triangle presentation. Direct multiplication
gives
$$
C^{-2}A^{-1}\colon j\longmapsto j+1\pmod {17},
\qquad (A^{-1}C^{-1}AC)^{14}=(0\,1\,2).
$$
Conjugating the latter by the former gives the consecutive
three-cycles, which
[generate $A_{17}$](../../../theorems/triangle-fibre-product-perfect.md).

The word $(xy^{-1})^{30}$ has trivial $\mu$-label, but its
[$\sigma$-label](../../reflected-power-bundle/results/labels.md)
moves $0$. Hence $\sigma(\ker\mu)$ is a nontrivial normal
subgroup of $A_{17}$ and is the whole group by simplicity.
After choosing the desired $\mu$-label, multiply by an element
of its kernel to prescribe the second label as well. $\blacksquare$
