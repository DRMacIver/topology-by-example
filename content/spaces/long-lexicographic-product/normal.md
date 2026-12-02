---
value: false
status: lean
lean: TopologyByExample.LongLexicographicProduct.not_normalSpace
---
## Proof

The map $\alpha\mapsto(\alpha,m)$ embeds $\omega_1$ as the set of block minima in $L$. This set is closed: its complement is the union of the open intervals $((\alpha,m),(\alpha+1,m))$. Extending the map by sending the final ordinal to $\infty$ embeds the compact ordinal interval $\omega_1+1$ as a closed subspace of $L^*$.

Their product is a closed copy of $\omega_1\times(\omega_1+1)$, which is [not normal](../omega-one-times-successor/normal.md). Since closed subspaces of normal spaces are normal, $L\times L^*$ cannot be normal. $\blacksquare$
