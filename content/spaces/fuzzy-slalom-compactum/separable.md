---
value: false
status: lean
lean: TopologyByExample.FuzzySlalom.not_separable
---
For every $x \in X$ and $n \in \mathbb{N}$, the set $B_x(n) = \{i \in \mathbb{N} : x(n, i) > 0\}$
has cardinality at most $n$ because every finite subset of $B_x(n)$ is witnessed by some fuzzy
small slalom near $x$. Given any countable subset $S \subseteq X$, the uncatchability of the chain
produces $\alpha < \kappa$ such that $A_\alpha \not\subseteq B_x$ for every $x \in S$. The open set
$V = \{y \in X : y(\alpha) > 0\}$ contains the indicator point $\Psi(\mathbf{1}_{A_\alpha})$ and
hence is nonempty, yet every $y \in V$ satisfies $A_\alpha(n) \subseteq B_y(n)$ for all $n$, so
$V \cap S = \emptyset$. $\blacksquare$
