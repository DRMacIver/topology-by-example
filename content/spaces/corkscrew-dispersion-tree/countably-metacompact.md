---
value: true
status: lean
lean: TopologyByExample.CorkscrewDispersionTreeUnit.countablyMetacompactSpace
---
We cover $X$ by countably many closed, countably metacompact subsets and apply the theorem that [a countable closed cover by countably metacompact subspaces implies countable metacompactness](../../theorems/countably-metacompact-countable-closed-cover.md).

For each integer $n \in \mathbb{Z}$, let $j_n : P \to T$ be the $n$-th closed plank chart of the Tychonoff corkscrew $T$, and define the *band map*
$$b_n : \bigsqcup_{w \in N} P \to X, \qquad b_n(w, y) = c_w(j_n(y)).$$
Each $b_n$ is continuous and injective. It is also a closed map: for any closed set $F \subseteq \bigsqcup_{w \in N} P$ and any $w \in N$, the preimage $c_w^{-1}(b_n(F))$ agrees with the closed set $j_n(F_w)$ (where $F_w = \{y \in P : (w, y) \in F\}$) except possibly at the single point $a^-$, so $c_w^{-1}(b_n(F))$ is closed in the Hausdorff space $T$. Thus each $b_n$ is a closed embedding.

Because the [deleted Tychonoff plank is countably metacompact](../deleted-tychonoff-plank/countably-metacompact.md), the disjoint sum $\bigsqcup_{w \in N} P$ is countably metacompact, so each band $b_n\bigl(\bigsqcup_{w \in N} P\bigr)$ is a closed countably metacompact subspace of $X$. The singletons $\{a\}$ and $\{r\}$ are closed (since $X$ is [T₁](t1.md)) and compact, hence countably metacompact. Because the charts $j_n$ cover all ordinary points of $T$, the sets $\{a\}$, $\{r\}$, and $b_n\bigl(\bigsqcup_{w \in N} P\bigr)$ ($n \in \mathbb{Z}$) form a countable closed cover of $X$ by countably metacompact subspaces. Therefore $X$ is countably metacompact. $\blacksquare$
