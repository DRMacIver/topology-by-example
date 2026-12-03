---
value: false
status: lean
lean: TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
---
Let $J = (1/4, 1/2)$ with its Euclidean topology, and let $e : J \to X$ be the inclusion of $J$ into the isolated layer of $X$ (as a map of sets). Enumerate $\mathbb{Q} \cap J$ without repetition as $(q_k)_{k \in \mathbb{N}}$. For each $n \in \mathbb{N}$, let $F_n \subseteq X$ be the union of all middle fibres at coordinates $q_k$ with $k \ge n$.

Each $F_n$ is closed in $X$: every isolated point has its singleton neighbourhood missing $F_n$, every middle point outside $F_n$ has a basic neighbourhood containing no other middle point, and the apex neighbourhood $f^{-1}((1/2, 1])$ misses $F_n$. The sets $F_n$ decrease with $n$ and have empty intersection.

Let $U \subseteq X$ be any open set containing $F_n$. By the [full-fibre neighbourhood property](results/middle-fibre-traces.md), for every $k \ge n$ the isolated trace $U \cap (0, 1)$ contains a deleted Euclidean neighbourhood $(l, b) \setminus \{q_k\}$ of $q_k$. Therefore $q_k$ belongs to the Euclidean closure in $J$ of the Euclidean interior of $e^{-1}(U) = U \cap J$. Because $\{q_k : k \ge n\}$ is dense in $J$ in the Euclidean topology, the Euclidean interior of $e^{-1}(U)$ is dense in $J$.

Since $J$ with its Euclidean topology is a nonempty Baire space, the [dense-interior obstruction](../../theorems/baire-dense-interior-metacompactness.md) applies to $(F_n)_{n \in \mathbb{N}}$ and $e : J \to X$, showing that $X$ is not countably metacompact. $\blacksquare$
