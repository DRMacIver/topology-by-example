---
name: Ultraconnected countably metacompact spaces are countably compact
kind: implication
hypotheses: [ultraconnected, countably-metacompact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.countablyCompactSpace_of_ultraconnectedSpace_of_countablyMetacompactSpace
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) [countably metacompact](../properties/countably-metacompact.md) space is [countably compact](../properties/countably-compact.md).

## Proof

If $X$ is empty, it is countably compact immediately. Assume now that $X$ is nonempty and let $\{U_n : n \in \mathbb{N}\}$ be a countable open cover of $X$. We show that $U_n = X$ for some $n \in \mathbb{N}$, which in particular yields a finite subcover.

Suppose for contradiction that $U_n \ne X$ for every $n \in \mathbb{N}$. Since $X$ is countably metacompact, $\{U_n : n \in \mathbb{N}\}$ admits a point-finite open refinement $\mathcal{V}$. Since [ultraconnected spaces are normal](ultraconnected-implies-normal.md), every point-finite open cover of $X$ admits a closed shrinking $\{F_V : V \in \mathcal{V}\}$ with $F_V \subseteq V$ closed for each $V \in \mathcal{V}$ and $\bigcup_{V \in \mathcal{V}} F_V = X$.

Choose a point $x_0 \in X$, and pick $V \in \mathcal{V}$ with $x_0 \in F_V$. Since $\mathcal{V}$ refines $\{U_n\}$, we have $V \subseteq U_n \subsetneq X$ for some $n$, so there exists $y \in X \setminus V$. By ultraconnectedness, the closures $\overline{\{x_0\}}$ and $\overline{\{y\}}$ intersect at some point $z \in X$. Because $F_V$ is closed and contains $x_0$, we have $z \in F_V \subseteq V$; because $X \setminus V$ is closed and contains $y$, we have $z \in X \setminus V$, a contradiction. $\blacksquare$
