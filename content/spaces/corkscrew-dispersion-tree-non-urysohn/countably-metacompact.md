---
value: true
status: lean
lean: TopologyByExample.S1ClusterCT2NonUrysohnCM.countablyMetacompactSpace
---
We cover $X$ by countably many closed, countably metacompact subsets and apply the theorem that [a countable closed cover by countably metacompact subspaces implies countable metacompactness](../../theorems/countably-metacompact-countable-closed-cover.md).

First, the stage-$0$ inclusion $\iota : B \to X$ is continuous, injective, and closed: for any closed set $F \subseteq B$, we have $\iota^{-1}(\iota(F)) = F$, while for every $w \in N$ the preimage $c_w^{-1}(\iota(F))$ is contained in $\{a^-\}$ and is therefore closed in the Hausdorff space $T$. Thus $\iota(B)$ is a closed subspace homeomorphic to $B$. Because $B$ is countable and [Hausdorff](../non-urysohn-space/t2.md) (hence T₁), it is metacompact (as [countable T₁ spaces are metacompact](../../theorems/countable-t1-implies-metacompact.md)) and therefore countably metacompact (as [metacompact spaces are countably metacompact](../../theorems/metacompact-implies-countably-metacompact.md)).

Second, for each integer $n \in \mathbb{Z}$, let $j_n : P \to T$ be the $n$-th closed plank chart of the Tychonoff corkscrew $T$, and define the *band map*
$$b_n : \bigsqcup_{w \in N} P \to X, \qquad b_n(w, y) = c_w(j_n(y)).$$
Each $b_n$ is continuous and injective. It is also a closed map: for any closed set $F \subseteq \bigsqcup_{w \in N} P$, we have $\iota^{-1}(b_n(F)) = \emptyset$, while for every $w \in N$ the preimage $c_w^{-1}(b_n(F))$ agrees with the closed set $j_n(F_w)$ (where $F_w = \{y \in P : (w, y) \in F\}$) except possibly at the single point $a^-$, so $c_w^{-1}(b_n(F))$ is closed in $T$. Thus each $b_n$ is a closed embedding. Because the [deleted Tychonoff plank is countably metacompact](../deleted-tychonoff-plank/countably-metacompact.md), the disjoint sum $\bigsqcup_{w \in N} P$ is countably metacompact, so each band $b_n\bigl(\bigsqcup_{w \in N} P\bigr)$ is a closed countably metacompact subspace of $X$.

Finally, the singleton $\{a\}$ is closed (since $X$ is [Hausdorff](t2.md), hence T₁) and compact, hence countably metacompact. Because the charts $j_n$ cover all ordinary points of $T$, the sets $\{a\}$, $\iota(B)$, and $b_n\bigl(\bigsqcup_{w \in N} P\bigr)$ ($n \in \mathbb{Z}$) form a countable closed cover of $X$ by countably metacompact subspaces. Therefore $X$ is countably metacompact. $\blacksquare$
