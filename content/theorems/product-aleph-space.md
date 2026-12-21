---
name: A product of two $\aleph$-spaces is an $\aleph$-space
kind: transfer
operator: product
rule: all-implies
property: aleph-space
status: lean
lean: TopologyByExample.Networks.Aleph.prod
lean_proof: TopologyByExample.Networks.Aleph.prod h1 h2
---
## Statement

If $X$ and $Y$ are [$\aleph$-spaces](../properties/aleph-space.md),
then so is $X\times Y$.

## Proof

The product is [regular](product-regular.md) and
[Hausdorff](product-t2.md). Write $\bigcup_i\mathcal B_i$ and
$\bigcup_j\mathcal C_j$ for $\sigma$-locally finite $k$-networks of
the factors, with each layer locally finite. For fixed $i,j$, the
rectangles $B\times C$ with $B\in\mathcal B_i$ and $C\in\mathcal C_j$
form a locally finite family. Indeed, take a neighbourhood in each
factor meeting only finitely many members of the corresponding layer
and use their product.

Let $K$ be compact and contained in an open set $U$. For each point of
$K$ choose an open rectangle $V\times W$ about it inside $U$ and a
closed neighbourhood $L$ inside that rectangle. The projections of
$K\cap L$ are compact subsets of $V$ and $W$. Cover them by finitely
many network members inside $V$ and $W$, respectively. Their pairwise
products cover $K\cap L$ inside $U$. Finitely many of the interiors of
the chosen $L$ cover $K$, so finitely many of the rectangles suffice.
$\blacksquare$
