---
value: true
status: lean
lean: TopologyByExample.RealsContinuumPower.baireSpace
---
Let $(U_n)_{n \in \mathbb{N}}$ be a sequence of dense open subsets of
$\mathbb{R}^I$, and let $O \subseteq \mathbb{R}^I$ be a nonempty open set.
Choose a closed basic cylinder $B_0 = \prod_{i \in I} F_{0, i} \subseteq O$
that restricts finitely many coordinates to compact intervals $[a, b]$ with
$a < b$ and leaves all other coordinates equal to $\mathbb{R}$. Then the
interior $\operatorname{int}(B_0)$ is a nonempty open cylinder. Recursively
choose a closed cylinder $B_{n+1} = \prod_{i \in I} F_{n+1, i}$ inside the
nonempty open set $U_n \cap \operatorname{int}(B_n)$ that likewise restricts
finitely many coordinates to nondegenerate compact intervals.

For each coordinate $i \in I$, the sets $F_{n, i}$ form a decreasing sequence.
If $i$ is ever restricted, say at step $m$, then $(F_{n, i})_{n \ge m}$ is a
decreasing sequence of nonempty closed subsets of the compact set $F_{m, i}$,
so $\bigcap_{n \in \mathbb{N}} F_{n, i}$ is nonempty. If $i$ is never
restricted, then $\bigcap_{n \in \mathbb{N}} F_{n, i} = \mathbb{R}$. Choosing a
point $x(i) \in \bigcap_{n \in \mathbb{N}} F_{n, i}$ for each $i \in I$ defines
a function $x \in \bigcap_{n \in \mathbb{N}} B_n \subseteq O \cap \bigcap_{n \in \mathbb{N}} U_n$.
Thus $\bigcap_{n \in \mathbb{N}} U_n$ is dense in $\mathbb{R}^I$. $\blacksquare$
