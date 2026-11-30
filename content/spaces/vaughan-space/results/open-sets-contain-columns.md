---
name: An open set containing $H$ or $K$ contains uncountably many columns from some height on
status: lean
lean: TopologyByExample.VaughanSpace.exists_not_bddAbove_of_isOpen
order: 6
---
## Statement

Let $U$ be an open set containing $H$ (respectively $K$). Then there is $m \in \mathbb{N}$
such that the set of countable ordinals $\alpha$ with $(\alpha, j) \in U$ for every $j \ge m$
has no upper bound in $\omega_1$.

## Proof

We treat $H$; the case of $K$ is the same with "odd or zero" for "even and nonzero". For
$m \in \mathbb{N}$ let $A_m$ be the set of $\alpha$ with $(\alpha, j) \in U$ for every
$j \ge m$. Let $E$ be the set of nonzero even ordinals that are not limits. For $\alpha \in E$
the point $t_\alpha$ lies in $H \subseteq U$, so $U$ contains a basic neighbourhood
$\{t_\alpha\} \cup \{(\alpha, j) : j \ge n\}$ of it, and $\alpha \in A_n$. So
$E \subseteq \bigcup_m A_m$.

Suppose that every $A_m$ has an upper bound $b_m$. Each $\{\gamma : \gamma \le b_m\}$ is
countable, since [every initial segment of $\omega_1$ is countable](../../omega-one/results/initial-segments-countable.md),
so $E$ is countable, and it has an upper bound $b$, since
[every countable subset of $\omega_1$ is bounded above](../../omega-one/results/countable-sets-bounded.md).
But of the ordinals $b + 1$ and $b + 2$, which are not limits, one is even and both are
nonzero, so one of them lies in $E$, a contradiction. $\blacksquare$
