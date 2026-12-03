---
value: true
status: lean
lean: TopologyByExample.AttachedDispersionFan.paracompactSpace
---
Let $\mathcal{U}$ be an open cover of $A$. Pulling $\mathcal{U}$ back along the embedding $\iota : K \to A$ gives an open cover $\{\iota^{-1}(U) : U \in \mathcal{U}\}$ of $K$. Because $K$ is [metrizable](../knaster-kuratowski-fan/metrizable.md), it is [paracompact](../../theorems/metrizable-implies-paracompact.md), so this cover of $K$ admits a locally finite open refinement $\mathcal{V}$.

Consider the open family $\mathcal{W} = \{r^{-1}(V) : V \in \mathcal{V}\}$ in $A$. It covers $A$, because for each $a \in A$ there is $V \in \mathcal{V}$ containing $r(a)$. It is locally finite: given $a \in A$, choose an open neighbourhood $O$ of $r(a)$ in $K$ meeting only finitely many members of $\mathcal{V}$; then $r^{-1}(O)$ is an open neighbourhood of $a$ in $A$ meeting only the corresponding finitely many members of $\mathcal{W}$. Finally, $\mathcal{W}$ refines $\mathcal{U}$: for each $V \in \mathcal{V}$, pick $U \in \mathcal{U}$ with $V \subseteq \iota^{-1}(U)$. Every $(x, 0) \in r^{-1}(V)$ satisfies $x \in V \subseteq \iota^{-1}(U)$, so $(x, 0) \in U$; if also $p_1 \in r^{-1}(V)$, then $p = r(p_1) \in V \subseteq \iota^{-1}(U)$, so $p_0 \in U$, which forces $p_1 \in U$ because every open neighbourhood of $p_0$ contains $p_1$. Hence $r^{-1}(V) \subseteq U$, and $A$ is paracompact. $\blacksquare$
