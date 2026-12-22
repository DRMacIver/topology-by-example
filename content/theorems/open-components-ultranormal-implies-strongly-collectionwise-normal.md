---
name: Ultranormal spaces with open components are strongly collectionwise normal
kind: implication
hypotheses: [open-components, ultranormal]
conclusion: strongly-collectionwise-normal
status: lean
lean: TopologyByExample.stronglyCollectionwiseNormal_of_openComponents
---
## Statement

Every [ultranormal](../properties/ultranormal.md) space with
[open components](../properties/open-components.md) is
[strongly collectionwise normal](../properties/strongly-collectionwise-normal.md).

## Proof

Let $R$ be a neighbourhood of the diagonal in $X\times X$. Suppose
$x,z$ belong to the same connected component. The closures of
$\{x\}$ and $\{z\}$ intersect, since otherwise a clopen separator would
disconnect the component. At a point $w$ in the intersection choose an
open neighbourhood $U$ with $U\times U\subseteq R$. Then $x,z\in U$,
so $(x,z)\in R$.

Thus $R$ contains the equivalence relation $S$ of belonging to the
same component. Since the components are open, $S$ is a neighbourhood
of the diagonal, and $S\circ S=S\subseteq R$. $\blacksquare$
