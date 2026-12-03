---
value: false
status: lean
lean: TopologyByExample.RudinDowker.not_scatteredSpace
---
Put $q = \omega_1 \cdot \omega_1$. Since $|q| = \aleph_1 \cdot \aleph_1 = \aleph_1 < \aleph_2$, we have $q < \omega_2 \le \omega_n$ for every $n \ge 2$, and $\operatorname{cf}(q) = \operatorname{cf}(\omega_1) = \aleph_1$. Let $A \subseteq X$ consist of all points taking the value $q$ at infinitely many coordinates $n \ge 2$. The point with $x(1) = \omega_1$ and $x(n) = q$ for all $n \ge 2$ belongs to $A$, so $A$ is nonempty.

Given $x \in A$ and a basic neighbourhood $(a, x]$ of $x$, choose a coordinate $n \ge 2$ at which $x(n) = q$. Since the ordinals $\omega_1(\alpha + 1)$ for $\alpha < \omega_1$ are cofinal in $q$, there is $\alpha < \omega_1$ such that $b = \omega_1(\alpha + 1)$ satisfies $a(n) < b < q$; moreover $\operatorname{cf}(b) = \aleph_1$. Let $y$ be obtained from $x$ by replacing $x(n)$ with $b$. Because every coordinate of $y$ has cofinality either $\aleph_1$ or equal to that of the corresponding coordinate of $x$, the finite uniform bound on the cofinalities of $x$ still bounds those of $y$, so $y \in X$. Furthermore $y \ne x$, $y \in (a, x]$, and $y$ still equals $q$ at infinitely many coordinates $m \ge 2$, so $y \in A$. Thus $A$ is a nonempty subset with no isolated points, and $X$ is not [scattered](../../properties/scattered.md). $\blacksquare$
