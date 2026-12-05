---
value: true
status: lean
lean: TopologyByExample.AttachedDispersionCantorChain.paracompactSpace
---
## Proof

Let $\{U_i : i \in I\}$ be an open cover of $A$. Pulling back along $\iota : X \to A$ yields an open cover $\{\iota^{-1}(U_i) : i \in I\}$ of the [dispersion Cantor chain](../dispersion-cantor-chain/index.md) $X$. Since $X$ is [paracompact](../dispersion-cantor-chain/paracompact.md), there is a locally finite open refinement $\{V_i : i \in I\}$ of $\{\iota^{-1}(U_i)\}$ covering $X$ with $V_i \subseteq \iota^{-1}(U_i)$ for each $i \in I$.

Then $\{r^{-1}(V_i) : i \in I\}$ is an open cover of $A$, and it is locally finite because $r$ is continuous. Moreover, for each $i \in I$ and $z \in r^{-1}(V_i)$, we have $\iota(r(z)) \in U_i$. If $z \in X \times \{0\}$, then $z = \iota(r(z)) \in U_i$; if $z = p_1$, then $\iota(r(z)) = p_0 \in U_i$, and every open neighbourhood of $p_0$ in $A$ contains $p_1$, so $z \in U_i$. Thus $r^{-1}(V_i) \subseteq U_i$ for every $i \in I$. Hence $A$ is paracompact. $\blacksquare$
