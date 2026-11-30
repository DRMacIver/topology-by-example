---
value: false
status: lean
lean: TopologyByExample.IntegerBroom.not_semiregularSpace
---
We show that every regular open set of $B$ containing $(2, 0)$ contains $(1, 0)$. Then the open set
$\{n : n \ge 2\} \times T$, which contains $(2, 0)$ but not $(1, 0)$, contains no regular open
neighbourhood of $(2, 0)$, and $B$ is not
[semiregular](../../properties/semiregular.md).

Let $R$ be a regular open set, $R = \operatorname{int} \overline{R}$, with $(2, 0) \in R$. If
$R = B$ there is nothing to show. Otherwise $R$ is open in $Y$, so it contains a basic set
$\{n : n \ge m\} \times V$ with $m \le 2$ and $V$ open in $T$, $0 \in V$. We claim that
$\mathbb{Z}_{>0} \times V \subseteq \overline{R}$. Let $(k, \theta)$ with $\theta \in V$, and let $N$
be a neighbourhood of it. If $N = B$ it meets $R$. Otherwise $N$ contains a basic set
$\{n : n \ge j\} \times V'$ containing $(k, \theta)$; then the point $(\max(j, m), \theta)$ lies in $N$
and in $\{n : n \ge m\} \times V \subseteq R$. So $(k, \theta) \in \overline{R}$. The set
$\mathbb{Z}_{>0} \times V$ is open, so it lies in $\operatorname{int} \overline{R} = R$, and in
particular $(1, 0) \in R$. $\blacksquare$
