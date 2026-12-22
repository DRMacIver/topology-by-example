---
value: false
status: lean
lean: TopologyByExample.LabelledLadders.not_groupable_of_diamond
lean_proof: "TopologyByExample.LabelledLadders.not_groupable_of_diamond required_pos_diamond"
---
Put $U_i=[\{i\}]$. A point labelled $\mathbb N\setminus\{i\}$
lies in every $U_j$ except $U_i$. Thus the $U_i$ are distinct proper
open sets. The labels of finitely many points have nonempty intersection,
so the $U_i$ form an $\omega$-cover.

Suppose a subfamily has a [grouping](../../properties/omega-choose-groupable.md)
$(\mathcal B_j)_{j\in\mathbb N}$. For each $n$ choose $j(n)\ge n$
such that $\mathcal B_{j(n)}$ contains none of $U_0,\dots,U_{n-1}$.
Only finitely many blocks are excluded since the blocks are disjoint.
Let $f(n)$ be the largest $i$ with $U_i\in\mathcal B_{j(n)}$.
Some label $B_x$ misses $[n,f(n)]$ for arbitrarily large $n$.
For each such $n$ no set in $\mathcal B_{j(n)}$ contains $x$.
This contradicts the grouping condition for $\{x\}$. $\blacksquare$
