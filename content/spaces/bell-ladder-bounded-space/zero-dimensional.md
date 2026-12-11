---
value: true
status: lean
lean: TopologyByExample.BellLadder.zeroDimensionalSpace
---
We show that $X$ has a base of sets that are both open and closed.

For a point $y \in X$ and a finite set $F \subseteq I$, let
$$C(y, F) = \{z \in X : z(i) = y(i) \text{ for all } i \in F\}.$$
These sets form a base of $X$, because the sets $\{z \in \{0, 1\}^I : z(i) = y(i)\ \text{for}\ i \in F\}$ form a base of the
product topology at $y$. Each of them is the intersection with $X$ of the set $\{z : z(i) = y(i) \text{ for } i \in F\}$, a finite intersection of preimages of points of the discrete two-point space under coordinate projections, and therefore both open and closed. $\blacksquare$
