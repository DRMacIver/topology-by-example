---
name: The open part below height zero
order: 4
status: lean
lean: TopologyByExample.PinchedCylinder.isOpenEmbedding_negative
---
## Statement

The restriction of $q$ to $X\times(-\infty,0)$ is an open embedding into $P(d)$.

## Proof

The restriction is continuous and injective. Every open set $U$ of this product is open in $X\times\mathbb R$ and satisfies $q^{-1}(q(U))=U$, since there are no identifications below height zero. Thus $q(U)$ is open. $\blacksquare$
