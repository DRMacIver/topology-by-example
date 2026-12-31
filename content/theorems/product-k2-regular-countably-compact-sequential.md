---
name: 'Compact generation with a regular countably compact factor and a sequential factor'
kind: transfer
operator: product
clauses:
  - [~arg1.regular, ~arg1.countably-compact, ~arg1.k1-space, ~arg2.sequential, result.k2-space]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.generated_seq
lean_proof: >-
  fun _ _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.generated_seq
---
## Statement

The [product](../operators/product.md) of a
[regular](../properties/regular.md)
[countably compact](../properties/countably-compact.md)
[$k_1$-space](../properties/k1-space.md) with a
[sequential](../properties/sequential.md) space is a
[$k_2$-space](../properties/k2-space.md).

## Proof

Write $X,Y$ for the factors in this order. Both are compactly
generated, by [preregularity and compact coherence](k1-space-r1-implies-k2-space.md)
for $X$ and by [sequentiality](sequential-implies-k2-space.md) for
$Y$. Suppose $A\subseteq X\times Y$ has closed preimage under every
continuous map from a compact Hausdorff space. As in the
[core-compact product proof](product-core-compact-k2.md),
$(\operatorname{id}_X\times g)^{-1}(A)$ is closed for every continuous
map $g:K\to Y$ from a compact Hausdorff space. In particular the
sections of $A$ at points of $Y$ are closed in $X$.

For compact $L\subseteq X$ put $P(L)=\pi_Y(A\cap(L\times Y))$.
For every such $g$, the set $g^{-1}(P(L))$ is closed since it is
the projection of a closed subset of $L\times K$ and $L$ is compact.
Thus $P(L)$ is closed.

For a closed $F\subseteq X$ define $P(F)$ by the same formula.
Let $y_n\in P(F)$ tend to $y$ and choose $x_n\in F$ with
$(x_n,y_n)\in A$. The space $X$ is
[totally countably compact](countably-compact-k1-space-imply-totally-countably-compact.md),
so some subsequence of $(x_n)$ lies in a compact set $L$.
Then $y\in P(L\cap F)\subseteq P(F)$ by compactness of $L\cap F$.
By sequentiality $P(F)$ is closed.

For $(x,y)\notin A$, take a closed neighbourhood $F$ of $x$ missing
the section at $y$. Then $F\times(Y\setminus P(F))$ is a neighbourhood
of $(x,y)$ disjoint from $A$. $\blacksquare$
