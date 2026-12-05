---
value: true
status: lean
lean: TopologyByExample.AttachedKnasterOmegaOneBouquet.countablyMetacompactSpace
---
## Proof

Given a countable open cover $\mathcal{U}$ of $X$, pull $\mathcal{U}$ back along the inclusion $B \to B_0 \subseteq X$ and choose a point-finite open refinement $\mathcal{V}$ in the [countably metacompact](../knaster-omega-one-bouquet/countably-metacompact.md) space $B$. Pulling $\mathcal{V}$ back along the retraction $r : X \to B$ gives a point-finite open cover of $X$. Because every $z \in X$ lies in every open set containing $(r(z), 0)$, each $r^{-1}(V)$ lies in the member of $\mathcal{U}$ whose trace contains $V$, so $\{r^{-1}(V) : V \in \mathcal{V}\}$ refines $\mathcal{U}$. $\blacksquare$
