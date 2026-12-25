---
value: true
status: lean
lean: TopologyByExample.SigmaPseudoArc.normalSpace
---
The pseudo-arc $P$ is [compact](../pseudo-arc/compact.md) and [metrizable](../pseudo-arc/metrizable.md), so the full power $P^{\mathbb{R}}$ is compact Hausdorff and therefore [normal](../../theorems/compact-t2-implies-normal.md). We show that any two disjoint closed subsets $A, B \subseteq \Sigma(\mathbb{R}, P)$ have disjoint closures in $P^{\mathbb{R}}$; disjoint open neighbourhoods of $\overline{A}$ and $\overline{B}$ in $P^{\mathbb{R}}$ then restrict to disjoint open neighbourhoods of $A$ and $B$ in $\Sigma(\mathbb{R}, P)$.

Suppose $p \in \overline{A} \cap \overline{B}$ in $P^{\mathbb{R}}$. Fixing a compatible metric on $P$, for every finite set $F \subseteq \mathbb{R}$ and every $n \in \mathbb{N}$ we may choose points $a_{F, n} \in A$ and $b_{F, n} \in B$ within distance $1 / (n + 1)$ of $p$ at every coordinate in $F$. Taking countable closures of supports yields a countable set $J \subseteq \mathbb{R}$ such that whenever $F \subseteq J$ is finite, the supports of all $a_{F, n}$ and $b_{F, n}$ lie in $J$. The truncation $p_J \in \Sigma(\mathbb{R}, P)$ agreeing with $p$ on $J$ and equal to $e$ outside $J$ is then the limit of the net $(a_{F, n})$ (indexed by finite $F \subseteq J$ and $n \in \mathbb{N}$), so $p_J \in A$; by the same argument with $(b_{F, n})$, $p_J \in B$, contradicting $A \cap B = \emptyset$. $\blacksquare$
