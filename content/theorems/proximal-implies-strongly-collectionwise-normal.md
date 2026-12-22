---
name: Proximal spaces are strongly collectionwise normal
kind: implication
hypotheses: [proximal]
conclusion: strongly-collectionwise-normal
status: lean
lean: TopologyByExample.ProximalSpace.stronglyCollectionwiseNormal
---
## Statement

Every [proximal](../properties/proximal.md) space is
[strongly collectionwise normal](../properties/strongly-collectionwise-normal.md).

## Proof

Given a neighbourhood $R$ of the diagonal, take a
[locally finite open cover](proximal-diagonal-cover.md) $(U_i)$ with
$U_i\times U_i\subseteq R$ for each $i$. The space is
[collectionwise normal](proximal-implies-collectionwise-normal.md),
hence [normal](collectionwise-normal-implies-normal.md), so the
shrinking lemma gives a closed cover $(C_i)$ with $C_i\subseteq U_i$.

Put $(x,y)\in S$ if for every $i$,
$$
x\in C_i\Rightarrow y\in U_i,\qquad y\in C_i\Rightarrow x\in U_i.
$$
At $p$, intersect the finitely many $U_i$ for which $p\in C_i$,
then remove the union of the remaining $C_i$. The removed union is
closed by local finiteness. The resulting open neighbourhood of $p$
has its square in $S$.

If $(x,y),(y,z)\in S$, take $i$ with $y\in C_i$. Both $x$ and $z$
belong to $U_i$, giving $(x,z)\in R$. $\blacksquare$
