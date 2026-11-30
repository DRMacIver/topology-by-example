---
value: false
status: lean
lean: TopologyByExample.VaughanSpace.not_normalSpace
---
By the result that [the sets $H$ and $K$ are closed](results/h-and-k-closed.md), $H$ and $K$
are disjoint closed sets. Suppose that $V$ is normal. Then there are disjoint open sets
$U \supseteq H$ and $U' \supseteq K$, and $\overline{U}$ misses $U'$, hence $K$. Applying
normality to the disjoint closed sets $\overline{U}$ and $K$ gives disjoint open sets
$O \supseteq \overline{U}$ and $W \supseteq K$.

By the result that
[an open set containing $H$ or $K$ contains uncountably many columns from some height on](results/open-sets-contain-columns.md),
there are $m_1, m_2 \in \mathbb{N}$ such that the set $A$ of $\alpha$ with $(\alpha, j) \in U$
for all $j \ge m_1$, and the set $B$ of $\alpha$ with $(\alpha, j) \in W$ for all $j \ge m_2$,
have no upper bound in $\omega_1$. By the result that
[two unbounded sets interleave below a limit](../omega-one/results/interleaving-unbounded-sets.md),
there is a limit $\mu$ such that for every $\beta < \mu$ there are $a \in A$ and $b \in B$ in
the interval $(\beta, \mu)$. Let $m = \max(m_1, m_2)$ and $p = (\mu, m)$.

Every basic neighbourhood $\{(\delta, m) : \beta < \delta \le \mu\}$ of $p$ contains $(a, m)$ for
some $a \in A$ with $\beta < a < \mu$, and $(a, m) \in U$ since $m \ge m_1$. So
$p \in \overline{U} \subseteq O$. In the same way every basic neighbourhood of $p$ contains a
point $(b, m) \in W$. So the open set $O$, a neighbourhood of $p$, contains a basic
neighbourhood of $p$, which meets $W$. This contradicts $O \cap W = \emptyset$. $\blacksquare$
