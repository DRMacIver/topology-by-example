---
value: false
status: lean
lean: TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
---
Suppose that an injective sequence $(g_n)$ converges to $x$ in $G$. Then $f_n = g_n - x$ is an injective sequence
converging to $0$. Discarding at most one term, we may assume that no $f_n$ is $0$. Let $m(n)$ be the greatest
element of $\operatorname{supp}(f_n)$, and let $T_k = \{m(n) : n \ge k\}$. We show that the sets $T_k$ would form a
base of $\mathcal{U}$, and that this is impossible.

*Every member of $\mathcal{U}$ contains some $T_k$.* Let $A \in \mathcal{U}$. As $H_A$ is a neighbourhood of $0$,
there is $k$ with $f_n \in H_A$ for all $n \ge k$. Then $m(n) \in \operatorname{supp}(f_n) \subseteq A$ for all
$n \ge k$, so $T_k \subseteq A$.

*Every $T_k$ is in $\mathcal{U}$.* Otherwise $\mathbb{N} \setminus T_k \in \mathcal{U}$, so
$T_j \subseteq \mathbb{N} \setminus T_k$ for some $j$. This is impossible, since $m(\max(j, k))$ is in both $T_j$
and $T_k$.

*A contradiction.* Each $T_k$ is infinite, because $\mathcal{U}$ contains every cofinite set and so has no finite
member. Choose $a_0 < a_1 < \dots$ with $a_k \in T_k$, and let $B = \{a_0, a_2, a_4, \dots\}$. The sets $T_k$ are
decreasing, so $T_k$ contains both $a_{2k}$ and $a_{2k+1}$. The first is in $B$ and the second is not, so $T_k$ is
contained neither in $B$ nor in $\mathbb{N} \setminus B$. Hence neither of these two sets is in $\mathcal{U}$,
which contradicts the definition of an ultrafilter. $\blacksquare$
