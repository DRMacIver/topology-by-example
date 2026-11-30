---
name: Closures of neighbourhoods of $\infty_E$
order: 1
status: lean
lean: TopologyByExample.ModifiedTelophase.closure_mem_nhds_top
---
## Statement

The closure of every neighbourhood of $\infty_E$ is a neighbourhood of $\infty_D$.

## Proof

Let $U$ be a neighbourhood of $\infty_E$; it contains $U_E(a)$ for some $a$. We show that
$U_D(a) \subseteq \overline{U}$.

Let $x > a$ be a point of $[0, \infty)$ and $W$ a neighbourhood of $x$. Then $W$ contains an
interval $[x, u)$ with $u > x$, and this interval contains an irrational number $y$. Then $y > a$
and $y \notin E$, so $y \in U_E(a) \subseteq U$, and $W$ meets $U$. So $x \in \overline{U}$.

Let $W$ be a neighbourhood of $\infty_D$; it contains some $U_D(b)$. An irrational number
$y > \max(a, b)$ lies in $U_D(b)$ and in $U_E(a)$, so $W$ meets $U$, and
$\infty_D \in \overline{U}$. $\blacksquare$
