---
value: false
status: lean
lean: TopologyByExample.LongLexicographicProduct.not_normalSpace
---
## Proof

Define $i : \omega_1 \to L$ by $i(\alpha) = (\alpha, m)$. For every $(\beta, y) \in L$, the preimage $i^{-1}(\{z \in L : z < (\beta, y)\})$ is $\{\alpha < \omega_1 : \alpha < \beta\}$ when $y = m$ and $\{\alpha < \omega_1 : \alpha < \beta + 1\}$ when $y > m$, while $i^{-1}(\{z \in L : z > (\beta, y)\})$ is $\{\alpha < \omega_1 : \alpha > \beta\}$. Every subbasic open ray of $L$ therefore has open preimage in $\omega_1$, and taking $y = m$ realises every subbasic open ray of $\omega_1$ as a preimage. Hence $i$ is a topological embedding. Its image is closed in $L$ because its complement is the union of the open intervals $((\alpha, m), (\alpha + 1, m))$ over $\alpha < \omega_1$.

Extending $i$ to $i^* : \omega_1 + 1 \to L^*$ by $i^*(\omega_1) = \infty$ similarly gives a continuous injection from the compact space $\omega_1 + 1$ into the Hausdorff space $L^*$, hence a closed embedding.

The product map $i \times i^*$ therefore embeds $\omega_1 \times (\omega_1 + 1)$ as a closed subspace of $L \times L^*$. Since $\omega_1 \times (\omega_1 + 1)$ is [not normal](../omega-one-times-successor/normal.md) and closed subspaces of normal spaces are normal, $L \times L^*$ is not normal. $\blacksquare$
