---
value: false
status: lean
lean: TopologyByExample.StoneCechRemainder.not_extremallyDisconnected
---
## Proof

Partition $\mathbb{N}$ into pairwise disjoint infinite subsets $C_n$ ($n \in \mathbb{N}$), and put $U = \bigcup_{n \in \mathbb{N}} C_n^*$. Then $U$ is open in $\mathbb{N}^*$. Suppose for contradiction that $\overline{U}$ is open. Then $\overline{U}$ is clopen, so by the [characterisation of clopen subsets](results/clopen-subsets.md), $\overline{U} = A^*$ for some $A \subseteq \mathbb{N}$. Since $C_n^* \subseteq A^*$ for every $n$, the [inclusion criterion](results/clopen-inclusion.md) shows that $C_n \setminus A$ is finite for every $n$.

Because each $C_n$ is infinite and $C_n \setminus A$ is finite, each intersection $C_n \cap A$ is nonempty; choose $x_n \in C_n \cap A$ and put $B = A \setminus \{x_n : n \in \mathbb{N}\}$. For each $n$, since the sets $C_k$ are pairwise disjoint, $C_n \setminus B = (C_n \setminus A) \cup \{x_n\}$ is still finite, so $C_n^* \subseteq B^*$ by the inclusion criterion. Thus $U \subseteq B^*$, and since $B^*$ is closed, $A^* = \overline{U} \subseteq B^*$. Applying the inclusion criterion once more makes $A \setminus B = \{x_n : n \in \mathbb{N}\}$ finite, contradicting that the points $x_n$ lie in pairwise disjoint sets and are therefore distinct. $\blacksquare$
