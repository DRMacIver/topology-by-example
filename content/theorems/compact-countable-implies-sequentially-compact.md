---
name: Countable compact spaces are sequentially compact
kind: implication
hypotheses: [compact, countable]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.seqCompactSpace_of_compactSpace_of_countable
cross_ids:
  pi-base: [T000439]
---
## Statement

Every [compact](../properties/compact.md) [countable](../properties/countable.md)
space is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $X$ be compact and countable, and let $(x_n)$ be a sequence in $X$. Suppose,
for a contradiction, that no subsequence of $(x_n)$ converges. Then $X$ is
nonempty, since it contains $x_0$; list its points, with repetitions if $X$ is
finite, as $e_0, e_1, e_2, \dots$.

*Claim 1: for every point $a \in X$ and every infinite set $S \subseteq \mathbb{N}$
there is an open set $U \ni a$ such that $x_n \notin U$ for infinitely many
$n \in S$.* Otherwise, for every open $U \ni a$ only finitely many $n \in S$ have
$x_n \notin U$. List $S$ in increasing order as $n_0 < n_1 < \dots$. For each open
$U \ni a$, $x_{n_k} \in U$ for all but finitely many $k$, so the subsequence
$(x_{n_k})$ converges to $a$, contrary to the assumption.

*The construction.* Put $S_0 = \mathbb{N}$. Given an infinite set $S_k$, Claim 1
gives an open set $U_k \ni e_k$ such that
$S_{k+1} = \{n \in S_k : x_n \notin U_k\}$ is infinite. This defines infinite sets
$S_0 \supseteq S_1 \supseteq S_2 \supseteq \cdots$ and open sets $U_k \ni e_k$,
and $x_n \notin U_k$ whenever $n \in S_{k+1}$.

The sets $U_k$ cover $X$, since $e_k \in U_k$ and every point is some $e_k$. By
compactness finitely many of them, say $U_k$ for $k \in F$, already cover $X$. The set $F$
is nonempty, since $X$ is. Let $m$ be the largest element of $F$, and choose
$n \in S_{m+1}$. Then $x_n \in U_k$ for some $k \in F$. But $k \le m$, so
$n \in S_{m+1} \subseteq S_{k+1}$ and $x_n \notin U_k$, a contradiction.
$\blacksquare$
