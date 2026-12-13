---
value: true
status: lean
lean: TopologyByExample.MediumCluster10.realsCocountablePoint_countablyTightSpace
---
## Proof

Let $A \subseteq X$ and $x \in \overline{A}$. If $x \in \mathbb{R}$, then since $\mathbb{R}$ is open and first countable in $X$, a countable subset of $A \cap \mathbb{R}$ has $x$ in its closure. If $x = \infty$ and $\infty \in A$, take $\{\infty\}$. If $x = \infty \notin A$, let $C$ be a countable dense subset of $A \cap \mathbb{R}$ in the Euclidean topology (which exists since $\mathbb{R}$ is hereditarily separable). Every open neighbourhood $U$ of $\infty$ meets $A \cap \mathbb{R}$ in some point $s$, and since $U \cap \mathbb{R}$ is Euclidean-open, $U$ must also meet $C$. Thus $\infty \in \overline{C}$. $\blacksquare$
