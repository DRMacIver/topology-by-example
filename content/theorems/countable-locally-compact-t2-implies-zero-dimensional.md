---
name: Countable locally compact Hausdorff spaces are zero-dimensional
kind: implication
hypotheses: [countable, locally-compact, t2]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.zeroDimensionalSpace_of_countable_of_locallyCompact_of_t2
---
## Statement

Every [countable](../properties/countable.md) [locally compact](../properties/locally-compact.md) [Hausdorff](../properties/t2.md) space is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Let $X$ be countable, locally compact, and Hausdorff. Then $X$ is regular and [second countable](countable-locally-compact-t2-implies-second-countable.md), hence normal. Given an open set $U$ and $x \in U$, Urysohn's lemma supplies a continuous function $f : X \to [0, 1]$ with $f(x) = 0$ and $f(X \setminus U) \subseteq \{1\}$. Since $f(X)$ is countable, some $r \in (0, 1) \setminus f(X)$, and $f^{-1}((-\infty, r)) = f^{-1}((-\infty, r])$ is a clopen neighbourhood of $x$ contained in $U$. $\blacksquare$
