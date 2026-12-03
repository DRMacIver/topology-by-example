---
property: countably-metacompact
value: true
status: lean
lean: TopologyByExample.LineWithOrigins.countablyMetacompactSpace
---
If $I$ is empty, the space is empty and hence countably metacompact vacuously. Otherwise write $X$ for the space, fix an index $i \in I$ with sheet $\varphi_i : \mathbb{R} \to X$, let $\pi : X \to \mathbb{R}$ be the projection $\pi([x, j]) = x$ (continuous since $\pi \circ \varphi_j = \operatorname{id}_{\mathbb{R}}$ for every $j \in I$), and let $O = \pi^{-1}(\{0\})$ be the set of origins.

For any closed set $A \subseteq X$, the set $B = \varphi_i^{-1}(A)$ is closed in $\mathbb{R}$. Because all sheets agree away from the origins,
$$A = \bigl(\pi^{-1}(B) \cap (X \setminus O)\bigr) \cup \bigl(O \cap (X \setminus T)\bigr),$$
where $T = O \setminus A$ is the set of origins outside $A$. Since [the origins form a closed discrete subspace](../results/origins-closed-discrete.md), both $O$ and $T$ are closed, so $X \setminus O$ and $X \setminus T$ are open. Every closed subset of the metric space $\mathbb{R}$ is a $G_\delta$ set (a countable intersection of open sets); by continuity of $\pi$, both $\pi^{-1}(B)$ and $O = \pi^{-1}(\{0\})$ are $G_\delta$ sets in $X$. Because finite intersections and finite unions of $G_\delta$ sets are $G_\delta$ sets, $A$ is a $G_\delta$ set.

By the [closed-set criterion](../../../theorems/closed-gdelta-implies-countably-metacompact.md), $X$ is countably metacompact. $\blacksquare$
