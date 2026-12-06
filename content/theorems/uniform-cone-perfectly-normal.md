---
name: Uniform-height cones and perfect normality
kind: transfer
operator: uniform-cone
rule: iff-all
property: perfectly-normal
status: lean
lean: TopologyByExample.UniformCone.perfectlyNormalSpace_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [perfectly normal](../properties/perfectly-normal.md) if and only if $X$ is perfectly normal.

## Proof

*If $X$ is perfectly normal.* Because [perfectly normal spaces are countably paracompact](perfectly-normal-implies-countably-paracompact.md), $X$ is normal and countably paracompact, so [$C_u(X)$ is normal](uniform-cone-normal-countably-paracompact.md). It remains to show that every closed set $F \subseteq C_u(X)$ is a $G_\delta$ set.

The interval $(0, 1]$ is metrizable and [second countable](../properties/second-countable.md), so every closed subset of $(0, 1]$ is a $G_\delta$ set. By the theorem on [closed $G_\delta$ sets in a product with a second countable factor](closed-gdelta-product-second-countable.md), the closed trace $F_0 = F \cap (X \times (0, 1])$ is a $G_\delta$ set in the open cylinder $X \times (0, 1]$. Write $F_0 = \bigcap_{n=0}^{\infty} U_n$ with each $U_n$ open in $X \times (0, 1]$.

- *Case $v \notin F$.* Then $F = F_0 = \bigcap_{n=0}^{\infty} U_n$, and each $U_n$ is open in $C_u(X)$ because the cylinder $X \times (0, 1]$ is open in $C_u(X)$. Thus $F$ is a $G_\delta$ set.
- *Case $v \in F$.* For each $n \in \mathbb{N}$, set $V_n = \bigcap_{k=0}^{n} U_k$ and
  $$G_n = V_n \cup \left\{z \in C_u(X) : h(z) < \frac{1}{n + 1}\right\}.$$
  Each $G_n$ is open in $C_u(X)$ and contains $F$. Conversely, suppose $z \in \bigcap_{n=0}^{\infty} G_n$. If $z = v$, then $z \in F$ by assumption. Otherwise $z = (x, t) \in X \times (0, 1]$ with $t > 0$; choose $N \in \mathbb{N}$ with $1/(N + 1) < t$. For every $m \in \mathbb{N}$, setting $n = \max(m, N)$ gives $1/(n + 1) \le 1/(N + 1) < t$, so $z \in G_n$ forces $z \in V_n \subseteq U_m$. Hence $z \in \bigcap_{m=0}^{\infty} U_m = F_0 \subseteq F$. Therefore $F = \bigcap_{n=0}^{\infty} G_n$ is a $G_\delta$ set.

*If $C_u(X)$ is perfectly normal.* The copy $X \times \{1\}$ at height $1$ is a subspace of $C_u(X)$ homeomorphic to $X$, and [every subspace of a perfectly normal space is perfectly normal](subspace-perfectly-normal.md), so $X$ is perfectly normal. $\blacksquare$
