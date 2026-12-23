---
value: true
status: lean
lean: TopologyByExample.RationalRows.uniqueSequentialLimits
---
*Compact sets of rationals are closed in $X$.* Let $C\subseteq\mathbb Q$ be compact. It is closed in
$\mathbb R$ and omits the irrational number $\ell_n$, so it contains only finitely many points of the $n$th row.
As $C$ is also closed in $\mathbb Q$, its complement in $X$ is open.

*Limits are unique.* Since $\mathbb Q$ is open in $X$ and Hausdorff, no sequence has two limits in $\mathbb Q$.
Suppose that a sequence converges to $q\in\mathbb Q$ and to $\infty$. Its late terms are rational and, together
with $q$, form a compact set $C$. The complement of $C$ is a neighbourhood of $\infty$ containing none of these
terms, a contradiction. $\blacksquare$
