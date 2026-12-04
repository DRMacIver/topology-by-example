---
value: true
status: lean
lean: TopologyByExample.HewittBernsteinTPD.countablyMetacompactSpace
---
First, the level space $L$ is countably metacompact: it is covered by the closed discrete axis $\mathbb{R} \times \{0\}$ together with the countably many closed metrizable subspaces $L \cap (\mathbb{R} \times [1/(n + 1), \infty))$ ($n \in \mathbb{N}$), and every metrizable space is countably metacompact, so $L$ is countably metacompact by the [countable closed cover theorem for countable metacompactness](../../theorems/countably-metacompact-countable-closed-cover.md).

For each $n \in \mathbb{Z}$, define the $n$-th band map $\beta_n : \bigsqcup_{i \in \mathbb{R}} L \to X$ by $\beta_n(i, y) = c_i(q_n(y))$, where the domain carries the topological disjoint sum topology. This map is continuous on each summand because $c_i$ and $q_n$ are continuous, and injective because $i$ and $y$ are recovered from $\beta_n(i, y)$. For any closed set $F \subseteq \bigsqcup_{i \in \mathbb{R}} L$ and any $j \in \mathbb{R}$, let $F_j = \{y \in L : (j, y) \in F\}$. On $T$, the preimage $c_j^{-1}(\beta_n(F))$ contains the closed set $q_n(F_j)$ (as $q_n : L \to T$ is a closed embedding), and any remaining points of $c_j^{-1}(\beta_n(F))$ lie in $\{a^-, a^+\}$. Since $\{a^-, a^+\}$ is finite and $T$ is Hausdorff, $c_j^{-1}(\beta_n(F))$ is closed in $T$ for every $j \in \mathbb{R}$, so $\beta_n(F)$ is closed in $X$.

Each band $B_n = \beta_n(\bigsqcup_{i \in \mathbb{R}} L)$ is therefore a closed subspace homeomorphic to $\bigsqcup_{i \in \mathbb{R}} L$, which is countably metacompact as [a disjoint sum of countably metacompact spaces is countably metacompact](../../theorems/disjoint-sum-countably-metacompact.md). Every point of $X$ lies in $B_n$ for some $n \in \mathbb{Z}$, so by the [countable closed cover theorem for countable metacompactness](../../theorems/countably-metacompact-countable-closed-cover.md), $X$ is countably metacompact. $\blacksquare$
