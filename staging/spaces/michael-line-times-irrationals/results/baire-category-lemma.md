---
name: A Baire category lemma
status: lean
lean: TopologyByExample.MichaelLineTimesIrrationals.isMeagre_not_mem_closure
order: 2
references:
  - {source: engelking, locator: "Example 5.1.32, pp. 309–310", note: "Michael's category argument, with the irrationals as the second factor"}
---
## Statement

Let $e \colon \mathbb{N}^{\mathbb{N}} \to \mathbb{R}$ be the map of
[the Engel series result](engel-series.md), let $n \in \mathbb{N}$, and let $G$
be an open subset of $M \times \mathbb{N}^{\mathbb{N}}$ containing every point
$(q, f)$ with $q$ rational and $|q - e(f)| \le 1/(n + 1)$. Then the set of
$f \in \mathbb{N}^{\mathbb{N}}$ such that $(e(f), f)$ is not in the closure of
$G$ is meagre in $\mathbb{N}^{\mathbb{N}}$.

## Proof

For $j \in \mathbb{N}$ let $E_j$ be the set of $f$ such that $(e(f), g) \notin G$
for every $g \in N(f, j)$. We show that every $f$ with
$(e(f), f) \notin \overline{G}$ lies in some $E_j$, and that each $E_j$ is
nowhere dense; then the set in question lies in the countable union
$\bigcup_j E_j$ of nowhere dense sets, so it is meagre.

*Covering.* Let $(e(f), f) \notin \overline{G}$. Since $e(f)$ is
[irrational](engel-series.md), it is isolated in $M$, so some basic
neighbourhood $\{e(f)\} \times N(f, j)$ of $(e(f), f)$ misses $G$; that is,
$f \in E_j$.

*Each $E_j$ is nowhere dense.* Suppose that the closure of $E_j$ has an interior
point $f_0$. Then $N(f_0, m) \subseteq \overline{E_j}$ for some $m$; let
$k = \max(m, j)$, so that $N(f_0, k) \subseteq \overline{E_j}$. By
[the Engel series result](engel-series.md) there is a rational $q$ in the
closure of $e(N(f_0, k))$.

Choose $g_1 \in N(f_0, k)$ with $|e(g_1) - q| < 1/(n + 1)$. Then
$(q, g_1) \in G$, and since $G$ is open and $q$ is rational there are $r > 0$ and
$l$ with $(q - r, q + r) \times N(g_1, l) \subseteq G$.

Choose $g_2 \in N(f_0, k)$ with $|e(g_2) - q| < r$. The set
$W = N(f_0, k) \cap e^{-1}((q - r, q + r))$ is open, since $e$ is continuous,
and contains $g_2 \in \overline{E_j}$, so it contains some $f \in E_j$. Both $f$
and $g_1$ agree with $f_0$ below $k \ge j$, so $g_1 \in N(f, j)$. And
$e(f) \in (q - r, q + r)$, so
$(e(f), g_1) \in (q - r, q + r) \times N(g_1, l) \subseteq G$. This contradicts
$f \in E_j$. $\blacksquare$
