---
name: Core-compact T₁ P-spaces are discrete
kind: implication
hypotheses: [p-space, t1, core-compact]
conclusion: discrete
status: lean
lean: TopologyByExample.PSpace.discreteTopology_of_coreCompactSpace
---
## Statement

Every [core-compact](../properties/core-compact.md) [T₁](../properties/t1.md) [P-space](../properties/p-space.md) is [discrete](../properties/discrete.md).

## Proof

Let $x \in X$. By core-compactness there is an open $V \ni x$ way below $X$: every open cover of $X$ has finitely many members covering $V$. Suppose $V$ were infinite, and let $D \subseteq V$ be countably infinite. In a T₁ P-space every countable set is closed, so for each $d \in X$ the set $X \setminus (D \setminus \{d\})$ is open; these sets cover $X$. Finitely many of them cover $V$, but each contains at most one point of $D$, a contradiction. So $x$ has a finite open neighbourhood, and in a T₁ space this makes $\{x\}$ open. $\blacksquare$
