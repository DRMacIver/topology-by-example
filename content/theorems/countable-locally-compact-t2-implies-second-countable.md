---
name: Countable locally compact Hausdorff spaces are second countable
kind: implication
hypotheses: [countable, locally-compact, t2]
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountableTopology_of_countable_of_locallyCompact_of_t2
---
## Statement

Every [countable](../properties/countable.md) [locally compact](../properties/locally-compact.md) [Hausdorff](../properties/t2.md) space is [second countable](../properties/second-countable.md).

## Proof

Let $X$ be countable, locally compact, and Hausdorff. Fix $x \in X$ and choose a compact neighbourhood $K$ of $x$. For each $y \in K \setminus \{x\}$ choose disjoint open sets $U_y \ni x$ and $V_y \ni y$. For any open neighbourhood $W$ of $x$, the closed subset $K \setminus W$ of $K$ is compact and covered by finitely many $V_{y_1}, \dots, V_{y_k}$, so $\operatorname{int}(K) \cap U_{y_1} \cap \dots \cap U_{y_k} \subseteq W$. Because $K$ is countable, the finite intersections of the sets $U_y$ intersected with $\operatorname{int}(K)$ form a countable open neighbourhood base $\mathcal{B}_x$ at $x$. Taking $\bigcup_{x \in X} \mathcal{B}_x$ yields a countable base for $X$. $\blacksquare$
