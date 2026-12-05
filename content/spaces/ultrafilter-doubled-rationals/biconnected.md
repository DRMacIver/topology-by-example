---
value: true
status: lean
lean: TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals.biconnectedSpace
---
## Proof

The space $X$ is connected because it is [strongly connected](strongly-connected.md). Consider the closed complement $D = X \setminus \mathbb{N} = (\mathbb{Q} \times \{0\}) \sqcup (\mathbb{Q} \times \{1\})$. The projection $\pi : D \to \mathbb{Q}$ sending $(q, i) \mapsto q$ is continuous: for any open $A \subseteq \mathbb{Q}$, the set $\mathbb{N} \cup (A \times \{0\}) \cup (A \times \{1\})$ is open in $X$ and meets $D$ in $\pi^{-1}(A)$. Because $\mathbb{Q}$ is totally disconnected, every connected subset $S \subseteq D$ lies in a single fibre $\{(q, 0), (q, 1)\}$, and the open sets $\mathbb{Q} \times \{0\}$ and $X \setminus \{(q, 0)\}$ separate $(q, 0)$ from $(q, 1)$ in $X$; thus $D$ is totally disconnected.

Now let $A \subseteq X$ be any connected subset with at least two points. Since $D$ is totally disconnected, $A$ meets $\mathbb{N}$, say at $n \in A \cap \mathbb{N}$. If $A \cap \mathbb{N} \notin \mathcal{F}$, then $S = \{n\} \cup (\mathbb{N} \setminus A) \in \mathcal{F}$ is open in $X$ (as a subset of $\mathbb{N}$), and $X \setminus \{n\}$ is open in $X$ because $X$ is $T_1$; these two open sets cover $A$, both meet $A$, and $A \cap S \cap (X \setminus \{n\}) = \emptyset$, contradicting connectedness of $A$. Hence $A \cap \mathbb{N} \in \mathcal{F}$ for every connected subset $A \subseteq X$ with at least two points.

Any two connected subsets $A, B \subseteq X$ with at least two points therefore satisfy $(A \cap B) \cap \mathbb{N} = (A \cap \mathbb{N}) \cap (B \cap \mathbb{N}) \in \mathcal{F}$, so $A \cap B \neq \emptyset$. Thus $X$ is biconnected. $\blacksquare$
