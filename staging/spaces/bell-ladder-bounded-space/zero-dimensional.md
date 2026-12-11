---
value: true
status: lean
lean: TopologyByExample.BellLadder.zeroDimensionalSpace
---
We show that $X$ has a base of sets that are both open and closed.

For a point $y \in X$ and a finite set $F \subseteq I$, let
$$C(y, F) = \{z \in X : z(i) = y(i) \text{ for all } i \in F\}.$$
These sets form a base of $X$, because the sets $\{z \in \{0, 1\}^I : z(i) = y(i)\ \text{for}\ i \in F\}$ form a base of the
product topology at $y$. Each of them is the intersection with $X$ of a subset of $\{0, 1\}^I$ that is open
(a finite intersection of sets $\{z : z(i) = y(i)\}$) and closed (a finite intersection of closed
sets $\{z : z(i) = y(i)\}$, each the preimage of a point of the discrete two-point space under a coordinate projection). So each $C(y, F)$ is open and closed in $X$. $\blacksquare$
