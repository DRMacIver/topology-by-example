---
name: Hausdorff spaces are KC
kind: implication
hypotheses: [t2]
conclusion: kc-space
status: lean
lean: TopologyByExample.kcSpace_of_t2Space
---
## Statement

Every [Hausdorff](../properties/t2.md) space is [KC](../properties/kc-space.md).

## Proof

Let $K$ be a compact subset of a Hausdorff space $X$, and let $x \in X \setminus K$.
For each $y \in K$, choose disjoint open sets $U_y$ containing $x$ and $V_y$
containing $y$. Because $K$ is compact, finitely many sets $V_{y_1}, \dots, V_{y_m}$
cover $K$. The intersection $U_{y_1} \cap \dots \cap U_{y_m}$ is then an open
neighbourhood of $x$ disjoint from $K$, so $K$ is closed. $\blacksquare$
