---
name: The points of rank at most $\alpha$ form a compact set
status: lean
lean: TopologyByExample.VaughanSpace.isCompact_setOf_rank_le
order: 4
---
## Statement

For every countable ordinal $\alpha$, the set $P_\alpha$ of points of rank at most $\alpha$ is
compact.

## Proof

By induction on $\alpha$. Suppose that $P_\gamma$ is compact for every $\gamma < \alpha$, and let
$\mathcal{U}$ be a cover of $P_\alpha$ by open sets.

*$\alpha$ not a limit.* The points of rank $\alpha$ are $t_\alpha$ and the column
$(\alpha, i)$, $i \in \mathbb{N}$. Some member of $\mathcal{U}$ contains $t_\alpha$, and with it a
basic neighbourhood $\{t_\alpha\} \cup \{(\alpha, j) : j \ge n\}$; finitely many more cover the
points $(\alpha, j)$ with $j < n$. If $\alpha = 0$ this covers $P_0$. Otherwise
$\alpha = \gamma + 1$, the rest of $P_\alpha$ is $P_\gamma$, which is compact, and finitely many
members of $\mathcal{U}$ cover it.

*$\alpha$ a limit.* Some members of $\mathcal{U}$ contain basic neighbourhoods
$W(\beta_h, n_h)$ of $h_\alpha$ and $W(\beta_k, n_k)$ of $k_\alpha$. Let $n = \max(n_h, n_k)$.
For each $i < n$, some member $U_i$ of $\mathcal{U}$ contains a basic neighbourhood
$\{(\delta, i) : \beta_i < \delta \le \alpha\}$ of $(\alpha, i)$. Let
$\beta < \alpha$ be the largest of $\beta_h$, $\beta_k$ and the $\beta_i$, $i < n$. Every point
$x$ with $\beta < \operatorname{rank} x \le \alpha$ is covered by these $n + 2$ members: if
$x = (\delta, i)$ with $i < n$, it lies in $U_i$; otherwise $x$ is not of the form
$(\delta, j)$ with $j < n$, and it lies in $W(\beta_h, n_h)$ or $W(\beta_k, n_k)$ according
to its colour at $\alpha$. The remaining points of $P_\alpha$ lie in $P_\beta$, which is
compact, so finitely many further members of $\mathcal{U}$ cover them. $\blacksquare$

Each $P_\alpha$ is also open, since every basic neighbourhood of a point $x$ consists of
points of rank at most $\operatorname{rank} x$.
