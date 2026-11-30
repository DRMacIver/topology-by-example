---
name: Extremally disconnected Hausdorff spaces are sequentially discrete
kind: implication
hypotheses: [extremally-disconnected, t2]
conclusion: sequentially-discrete
status: lean
lean: TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected
cross_ids:
  pi-base: [T000010, T000193]
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
[Hausdorff](../properties/t2.md) space is
[sequentially discrete](../properties/sequentially-discrete.md): every convergent
sequence is eventually equal to its limit.

## Proof

Let $X$ be extremally disconnected and Hausdorff. We first show that in $X$ the
closures of two disjoint open sets $U$ and $V$ are disjoint. The set $V$ is open and
disjoint from $U$, so it is disjoint from $\overline{U}$. The set $\overline{U}$ is
open, since $X$ is extremally disconnected, and disjoint from $V$, so it is
disjoint from $\overline{V}$.

Now let $x_n \to x$ in $X$, and suppose, for a contradiction, that $x_n \ne x$ for
infinitely many $n$. The terms with $x_n \ne x$ form a subsequence $(y_k)$ with
$y_k \to x$ and $y_k \ne x$ for every $k$. We build two disjoint open sets whose
closures both contain $x$.

*Construction.* Since $X$ is Hausdorff, for each $k$ there are disjoint open sets
$P_k \ni y_k$ and $Q_k \ni x$. Let $Q'_k = Q_0 \cap Q_1 \cap \dots \cap Q_k$, an open
set containing $x$; the sets $Q'_k$ decrease as $k$ grows. Since $y_k \to x$, every
$Q'_k$ contains $y_m$ for all large $m$. So we can choose indices
$n_0 < n_1 < n_2 < \cdots$ with $n_0 = 0$ and $y_{n_{j+1}} \in Q'_{n_j}$ for every
$j$. Let
$$O_j = P_{n_{j+1}} \cap Q'_{n_j},$$
an open set containing $y_{n_{j+1}}$.

*The sets $O_j$ are pairwise disjoint.* Let $i < j$. Then $O_i \subseteq P_{n_{i+1}}$,
and $O_j \subseteq Q'_{n_j} \subseteq Q_{n_{i+1}}$ because $n_{i+1} \le n_j$. Since
$P_{n_{i+1}}$ and $Q_{n_{i+1}}$ are disjoint, so are $O_i$ and $O_j$.

*Conclusion.* Let $U = \bigcup_j O_{2j}$ and $V = \bigcup_j O_{2j+1}$. These are
open, and disjoint since the $O_j$ are pairwise disjoint. The indices $n_j$ are
strictly increasing, so $y_{n_{j+1}} \to x$ as $j \to \infty$, and so do its
subsequences $(y_{n_{2j+1}})$, with $y_{n_{2j+1}} \in O_{2j} \subseteq U$, and
$(y_{n_{2j+2}})$, with $y_{n_{2j+2}} \in O_{2j+1} \subseteq V$. So
$x \in \overline{U} \cap \overline{V}$, contrary to the first paragraph. Hence
$x_n = x$ for all but finitely many $n$. $\blacksquare$
