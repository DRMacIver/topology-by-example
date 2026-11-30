---
value: true
status: lean
lean: TopologyByExample.MichaelLine.instTotallySeparatedSpace
---
Let $x \ne y$. We find a set that is both open and closed and contains $x$ but
not $y$.

*If $x$ or $y$ is irrational.* By symmetry suppose that $x$ is irrational
(otherwise exchange the roles of $x$ and $y$, and take the complement of the set
found). The set $\{x\}$ is open, and closed since its complement is open in the
Euclidean topology, hence in $M$.

*If $x$ and $y$ are rational.* Suppose $x < y$ (the case $y < x$ is the same
with the inequalities reversed). Choose an irrational $a$ with $x < a < y$. The
set $(-\infty, a)$ is open in the Euclidean topology, hence in $M$, and its
complement $(a, \infty) \cup \{a\}$ is the union of a Euclidean open set and a
set of irrationals, so it is open as well. So $(-\infty, a)$ is open and closed,
contains $x$ and does not contain $y$. $\blacksquare$
