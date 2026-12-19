---
name: 'A $G_\delta$ space with a $\sigma$-locally finite network is subparacompact'
kind: implication
hypotheses: [gdelta-space, sigma-locally-finite-network]
conclusion: subparacompact
status: lean
lean: TopologyByExample.NetworkPairs.subpara_gdelta
---
## Statement

Every [$G_\delta$ space](../properties/gdelta-space.md) with a
[$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md)
is [subparacompact](../properties/subparacompact.md).

## Proof

Fix an open cover. Retain each network member $N$ contained in some
member of the cover, and choose one such cover member $U_N$. These
$N$ still cover the space by the network property. Write
$U_N=\bigcup_{k\in\mathbb N} F_{N,k}$ with each $F_{N,k}$ closed.

The closed sets $\overline N\cap F_{N,k}$ refine the cover and
together cover the space. Group them by the original locally finite
family and the index $k$. Each resulting family is locally finite,
since an open set missing $N$ also misses $\overline N$.

Well order each family. The union of the predecessors of any member
is closed by local finiteness, hence a $G_\delta$. Apply the
[order-one refinement lemma](order-one-on-well-ordered-family.md)
to each family and combine the resulting countably many sequences
into one. Every point belongs to some closed member, so at some
stage it belongs to exactly one set of the open refinement. $\blacksquare$
