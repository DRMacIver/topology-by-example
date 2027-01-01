---
name: 'Countable ultrafilter sums preserve thinning for compact incidence'
kind: general
status: lean
lean: TopologyByExample.Alpha.Overlap.Thin.bind
---
## Statement

Say an [ultrafilter](../glossary/filter-and-ultrafilter.md) $u$
on $X$ *allows thinning* if the following holds. Given an array
$(S_n)$ of subsets of $X$ with
[compact incidence](alpha-incidence-compact-rank.md) and an infinite
$I\subseteq\mathbb N$ with each $S_n\notin u$ for $n\in I$,
some infinite $J\subseteq I$ has $\bigcup_{n\in J}S_n\notin u$.

Suppose $u$ on $\mathbb N$ and each $v_i$ on $X$ allow thinning.
Then so does the *sum* $\sum_u v_i$, defined by
$$
A\in\sum_u v_i\quad\Longleftrightarrow\quad
\{i:A\in v_i\}\in u.
$$

## Proof

*Thinning in the index ultrafilter.* Let $S$ and $I$ satisfy the
hypotheses for the sum. Put $T_n=\{i:S_n\in v_i\}$. For each
ultrafilter $w$ on $\mathbb N$ the indices with $T_n\in w$ are
exactly those with $S_n\in\sum_w v_i$. Thus $T$ has compact
incidence. Thin $I$ to an infinite $K$ with
$E=\mathbb N\setminus\bigcup_{n\in K}T_n\in u$. For $i\in E$
all the $S_n$ with $n\in K$ lie outside $v_i$.

*Thinning in the summands.* Starting with $K$, take successive
infinite subsets $K_i$, thinning at step $i$ so that
$\bigcup_{n\in K_i}S_n\notin v_i$ if $i\in E$. Keep the current
set unchanged otherwise. Choose $j_i\in K_i$ with $j_i>i$.
Then $J=\{j_i:i\in\mathbb N\}$ is infinite and $J\setminus K_i$
is finite for every $i$.

For each $i\in E$, the union over $J$ is contained in the union
over $K_i$ together with finitely many other $S_n$, $n\in K$.
All these sets lie outside $v_i$, so their finite union does too.
As $E\in u$, the union over $J$ lies outside the sum.
$\blacksquare$
