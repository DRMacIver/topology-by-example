---
value: false
status: lean
lean: TopologyByExample.SorgenfreyLine.not_sigmaCompactSpace
---
## Proof

We show that every compact subset $K$ of $\mathbb{S}$ is countable. Since
$\mathbb{R}$ is uncountable and a countable union of countable sets is
countable, $\mathbb{S}$ is then not a countable union of compact sets.

*For each $x \in \mathbb{R}$ there is a rational $q_x < x$ such that every
$y \in K$ with $y < x$ satisfies $y < q_x$.* The ray $(-\infty, x)$ is closed in
$\mathbb{S}$, its complement $[x, \infty)$ being a union of basic intervals
$[a, b)$. So $L = K \cap (-\infty, x)$ is a closed subset of $K$, and hence
compact. If $L$ is empty, any rational $q_x < x$ will do. Otherwise $L$ has a
greatest element $m$. Indeed, if it had none, the sets $(-\infty, y)$,
$y \in L$, which are open in $\mathbb{S}$, would cover $L$; finitely many of
them, $(-\infty, y_1), \dots, (-\infty, y_k)$, would cover $L$, but the
largest $y_i$ lies in $L$ and in none of them. Since $m < x$, choose a rational
$q_x$ with $m < q_x < x$. Every $y \in K$ with $y < x$ lies in $L$, so
$y \le m < q_x$.

*The map $x \mapsto q_x$ is strictly increasing on $K$.* Let $x < y$ in $K$.
Then $q_x < x$, and $x < q_y$ since $x \in K$ and $x < y$. So $q_x < q_y$.

Hence $x \mapsto q_x$ is an injective map from $K$ to $\mathbb{Q}$, and $K$ is
countable. $\blacksquare$

Since [compact spaces are σ-compact](../../theorems/compact-implies-sigma-compact.md),
the Sorgenfrey line is not compact. Being Lindelöf, it is not weakly locally
compact, since
[weakly locally compact Lindelöf spaces are σ-compact](../../theorems/lindelof-weakly-locally-compact-implies-sigma-compact.md),
and not countably compact, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md).
