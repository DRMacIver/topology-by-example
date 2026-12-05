---
value: true
status: lean
lean: TopologyByExample.CompactUltrafilterTopology.biconnectedSpace
---
## Proof

As every two nonempty open subsets of $X$ intersect, $X$ is connected. We show that every connected subset $S \subseteq X$ with at least two points satisfies $S \cap \mathbb{N} \in \mathcal{F}$.

Suppose for contradiction that $S \subseteq X$ is connected, has at least two points, and satisfies $S \cap \mathbb{N} \notin \mathcal{F}$. Since $\mathcal{F}$ is an ultrafilter, $A = \mathbb{N} \setminus S \in \mathcal{F}$. For any $k \in S \cap \mathbb{N}$, the set $U = A \cup \{k\} \subseteq \mathbb{N}$ belongs to $\mathcal{F}$ and omits $\infty$, so $U$ is open in $X$ and satisfies $U \cap S = \{k\}$. Since $X$ is T₁, $\{k\}$ is also closed in $S$, so $\{k\}$ is a nonempty clopen subset of the connected set $S$. This forces $S = \{k\}$, contradicting that $S$ has at least two points. Hence $S \cap \mathbb{N} = \emptyset$, so $S \subseteq \{\infty\}$, again contradicting that $S$ has at least two points.

Therefore, if $S$ and $T$ are connected subsets of $X$ each having at least two points, then both $S \cap \mathbb{N}$ and $T \cap \mathbb{N}$ belong to $\mathcal{F}$, so their intersection $(S \cap T) \cap \mathbb{N} \in \mathcal{F}$ is nonempty. Thus $X$ is biconnected. $\blacksquare$
