---
value: false
status: lean
lean: TopologyByExample.CrossedColumns.not_compactSpace
---
Write $A(p)$ for the set consisting of $p$ and all labels with parent
$p$. For a compact set $K$ the following two sets of labels are finite.
$$
\begin{aligned}
C(K)&=\{p:(p,a)\in K\text{ for some }a<\Omega\},\\
E(K)&=\{q:M_q\in K\}\setminus\bigcup_{p\in C(K)} A(p).
\end{aligned}
$$

*Open sets for testing compactness.* Let $D,T$ be sets of labels
and $\delta<\Omega$. Suppose that $c(q)\le\delta$ for all $q\in T$
and that $A(p)$ misses $T$ for every $p\in D$. Let $V(D,T,\delta)$
contain the following points and no others.

* All tops $M_p$ with $p\notin T$.
* All $(p,a)$ with $p\notin T$ for which $p\in D$ or $a>\delta$.

This set is upper. Indeed, a point in a column of $D$ cannot lie below
a top indexed by $T$, and neither can a point above level $\delta$
in a column outside $T$. In each column the set is empty, the whole
column or the part strictly above $\delta$. Thus it is
[Scott-open](scott.md).

*Finiteness of $C(K)$.* For each $\delta<\Omega$ the open sets
$V(\{p\},\varnothing,\delta)$ cover $K$ as $p$ varies. A finite
subcover shows that $K$ meets only finitely many columns at levels
at most $\delta$. If $C(K)$ were infinite, choose countably many
distinct labels in it and one point of $K$ below each corresponding
top in its column. The levels of these points have a common countable
upper bound, a contradiction.

*Finiteness of $E(K)$.* If this set were infinite, take a countably
infinite subset $S$ and a countable upper bound $\delta$ for the
ordinals $c(q)$ with $q\in S$. The sets
$V(C(K),S\setminus\{p\},\delta)$ cover $K$ as $p$ varies. Each contains
at most one of the tops indexed by $S$, so no finite subfamily
covers $K$.

The whole space meets infinitely many columns below their tops and
therefore cannot be compact. $\blacksquare$
