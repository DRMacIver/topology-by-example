---
value: true
status: lean
lean: TopologyByExample.HewittCondensedBernsteinNiemytzki.countablyMetacompactSpace
---
For each $n \in \mathbb{Z}$, define the $n$-th band map $\beta_n : \bigsqcup_{i \in \mathbb{R}} N \to X$ by $\beta_n(i, y) = c_i(q_n(y))$, where the domain carries the topological disjoint sum topology.

We show that $\beta_n$ is a closed embedding. It is continuous on each summand because $c_i$ and $q_n$ are continuous, and injective because the index $i$ and Niemytzki coordinate $y$ are recovered from $\beta_n(i, y)$. For any closed set $F \subseteq \bigsqcup_{i \in \mathbb{R}} N$ and any $j \in \mathbb{R}$, let $F_j = \{y \in N : (j, y) \in F\}$. On $T$, the preimage $c_j^{-1}(\beta_n(F))$ contains the closed set $q_n(F_j)$ (as $q_n : N \to T$ is a closed embedding), and any point of $c_j^{-1}(\beta_n(F)) \setminus q_n(F_j)$ must be one of the two ends $a^-, a^+$. Since $\{a^-, a^+\}$ is finite and $T$ is [Hausdorff](../bernstein-niemytzki-corkscrew/t2.md), $c_j^{-1}(\beta_n(F))$ is closed in $T$ for every $j \in \mathbb{R}$, so $\beta_n(F)$ is closed in $X$.

Each band $B_n = \beta_n(\bigsqcup_{i \in \mathbb{R}} N)$ is therefore a closed subspace homeomorphic to $\bigsqcup_{i \in \mathbb{R}} N$. Because the Niemytzki plane is [countably metacompact](../niemytzki-plane/countably-metacompact.md), each $B_n$ is countably metacompact as [a disjoint sum of countably metacompact spaces is countably metacompact](../../theorems/disjoint-sum-countably-metacompact.md). Every ordinary point of $T$ lies in $q_n(N)$ for some $n \in \mathbb{Z}$, so the countably many closed subspaces $B_n$ ($n \in \mathbb{Z}$) cover $X$. By the [countable closed cover theorem for countable metacompactness](../../theorems/countably-metacompact-countable-closed-cover.md), $X$ is countably metacompact. $\blacksquare$
