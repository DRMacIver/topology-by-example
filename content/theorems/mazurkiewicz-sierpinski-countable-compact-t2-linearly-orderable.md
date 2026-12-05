---
name: Countable compact Hausdorff spaces are linearly orderable
kind: implication
hypotheses:
- compact
- t2
- countable
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.CompactHausdorff.mazurkiewicz_sierpinski_countable_compact_t2
---
## Statement

Every [countable](../properties/countable.md) [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space is [linearly orderable](../properties/linearly-orderable.md).

## Proof

Every countable compact Hausdorff space is scattered and zero-dimensional. Consider the Cantor–Bendixson derived sets $X^{(\alpha)}$ of $X$: because $X$ is scattered, $X^{(\alpha)}$ becomes empty at some ordinal, and by compactness the last nonempty derived set $X^{(\alpha)}$ is finite and nonempty, say of size $n \ge 1$. Proceed by well-founded induction on the lexicographic pair $(\alpha, n)$, proving that $X$ is homeomorphic to the well-ordered ordinal space $[0, \omega^\alpha \cdot n]$ equipped with its order topology.

When $n > 1$, the $n$ points of $X^{(\alpha)}$ can be separated in the zero-dimensional compact Hausdorff space $X$ by a clopen partition $X = U \cup V$ where $U$ contains one point of $X^{(\alpha)}$ and $V$ contains the remaining $n - 1$. Both $U$ and $V$ are countable compact Hausdorff spaces with strictly smaller invariant, so by the induction hypothesis $U$ and $V$ are homeomorphic to $[0, \omega^\alpha]$ and $[0, \omega^\alpha \cdot (n - 1)]$ respectively; their disjoint union is therefore homeomorphic to $[0, \omega^\alpha \cdot n]$.

When $n = 1$, let $p$ be the unique point of $X^{(\alpha)}$. If $\alpha = 0$ then $X = \{p\}$ is trivially homeomorphic to $[0, 0]$. If $\alpha > 0$, then $X$ is second countable (being countable and compact Hausdorff) and zero-dimensional, so $p$ has a strictly decreasing clopen neighbourhood base $X = C_0 \supseteq C_1 \supseteq \cdots$ with $\bigcap_k C_k = \{p\}$. Each shell $S_k = C_k \setminus C_{k+1}$ is clopen and avoids $p$, hence has Cantor–Bendixson rank strictly below $\alpha$, so by the induction hypothesis each $S_k$ is homeomorphic to a compact successor ordinal space $[0, \beta_k]$ with $\beta_k < \omega^\alpha$. Moreover, every $\gamma < \alpha$ is exceeded by the ranks of infinitely many shells, so $\sum_{k=0}^\infty (\beta_k + 1) = \omega^\alpha$. Concatenating these well-ordered shells with $p$ placed at the top yields a homeomorphism between $X$ and $[0, \omega^\alpha]$. Transferring the linear order back along the homeomorphism exhibits $X$ as linearly orderable. $\blacksquare$
