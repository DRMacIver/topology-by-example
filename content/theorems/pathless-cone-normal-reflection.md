---
name: Normality of a lexicographic cone forces countable paracompactness of its original space
kind: transfer
operator: pathless-cone
clauses:
  - [~result.normal, arg1.countably-paracompact]
lean: TopologyByExample.PathlessCone.countablyParacompactSpace_of_normalSpace
lean_proof: fun h ↦ by let := h; exact TopologyByExample.PathlessCone.countablyParacompactSpace_of_normalSpace
status: lean
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 18, Corollary 4.3, p. 802
    note: the normal-product obstruction used on a convergent height sequence
---
## Statement

If the uniform cone with lexicographic height over $X$ is normal, then $X$ is
countably paracompact.

## Proof

Choose $0_K<\delta<1_K$. The closed part of the cone at heights at least
$\delta$ has the product topology $X\times[\delta,1_K]$. Normality of the
cone therefore gives normality of this product.

The interval $K$ is densely ordered and first countable. There is a strictly
decreasing sequence $t_n\in(\delta,1_K)$ converging to $\delta$. The
[convergent-sequence criterion for normal products](normal-product-convergent-sequence.md)
now makes $X$ countably paracompact. $\blacksquare$
