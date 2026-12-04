---
name: Biconnected scattered spaces are strongly connected
kind: implication
hypotheses: [biconnected, scattered]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_biconnectedSpace_of_scatteredSpace
---
## Statement

Every [biconnected](../properties/biconnected.md), [scattered](../properties/scattered.md) space is [strongly connected](../properties/strongly-connected.md).

## Proof

Let $X$ be a biconnected, scattered space, and suppose for a contradiction that $f : X \to \mathbb{R}$ is a non-constant continuous function. Choose points $a, b \in X$ with $f(a) < f(b)$, and pick real numbers $c_1 < c_2$ with $f(a) < c_1 < c_2 < f(b)$.

The open sets $U_1 = f^{-1}((-\infty, c_1))$ and $U_2 = f^{-1}((c_2, \infty))$ are nonempty. Because $X$ is scattered, $U_1$ has an isolated point $x_1$ and $U_2$ has an isolated point $x_2$; since $U_1$ and $U_2$ are open in $X$, the singletons $\{x_1\}$ and $\{x_2\}$ are open in $X$. Since $X$ is connected and has at least two points, neither singleton is closed, so there exist points $y_1 \in \overline{\{x_1\}} \setminus \{x_1\}$ and $y_2 \in \overline{\{x_2\}} \setminus \{x_2\}$.

Each two-point set $\{x_i, y_i\}$ lies between $\{x_i\}$ and its closure and is therefore [connected](preconnected-between-closure.md) with two points. By continuity of $f$, we have $f(\overline{\{x_1\}}) \subseteq (-\infty, c_1]$ and $f(\overline{\{x_2\}}) \subseteq [c_2, \infty)$, so $\{x_1, y_1\}$ and $\{x_2, y_2\}$ are disjoint. This contradicts the biconnectedness of $X$. Therefore $X$ is strongly connected. $\blacksquare$
