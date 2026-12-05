---
value: false
status: lean
lean: TopologyByExample.UncountablePetalBouquet.not_perfectlyNormalSpace
---
## Proof

Because $X$ is [Hausdorff](t2.md), the singleton $\{\infty\}$ is closed in $X$. We show that $\{\infty\}$ is not a $G_\delta$ set.

Suppose for contradiction that $\{\infty\} = \bigcap_{n \in \mathbb{N}} U_n$ with each $U_n$ open in $X$. For each $n \in \mathbb{N}$, the set $K_n = Y \setminus U_n$ is compact in $Y$. Because the open petals $\{\alpha\} \times (0, 1]$ cover $K_n$, finitely many of them suffice, so the set $F_n \subseteq \omega_1$ of petals meeting $K_n$ is finite. Then $S = \bigcup_{n \in \mathbb{N}} F_n$ is a countable subset of $\omega_1$, so there exists $\alpha < \omega_1$ with $\alpha \notin S$. The point $(\alpha, 1) \in Y$ avoids every $K_n$, so $(\alpha, 1) \in \bigcap_{n \in \mathbb{N}} U_n = \{\infty\}$, a contradiction.

By [a space with a closed set that is not $G_\delta$ is not perfectly normal](../../theorems/closed-not-g-delta-not-perfectly-normal.md), $X$ is not perfectly normal. $\blacksquare$
