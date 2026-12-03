---
value: true
status: lean
lean: instance
---
Let $\{U_j : j \in J\}$ be a countable family of open sets in $Y$, and let $x \in \bigcap_{j \in J} U_j$. If $J$ is empty, the intersection is all of $Y$, which is open. Otherwise, for each $j \in J$ choose a basic box $(a_j, x] \subseteq U_j$ with $a_j(n) < x(n)$ for all $n \ge 1$. For each coordinate $n \ge 1$, the uncountable cofinality of $x(n)$ implies $b(n) = \sup_{j \in J} a_j(n) < x(n)$. Then $x \in (b, x] \subseteq \bigcap_{j \in J} U_j$, so the intersection is open. $\blacksquare$
