---
value: false
status: lean
lean: TopologyByExample.RudinRealcompactification.not_lindelofSpace
---
For each binary sequence $s : \{2, 3, \dots\} \to \{0, 1\}$, let $U_s \subseteq Y$ consist of all points $x \in Y$ such that $x(n) > \omega_1$ when $s(n) = 1$ and $x(n) \le \omega_1$ when $s(n) = 0$. For each $n \ge 2$, the coordinate cuts $\{x \in Y : x(n) \le \omega_1\}$ and $\{x \in Y : x(n) > \omega_1\}$ are open (the first is a union of boxes $(0, x]$, and for any $x$ in the second, $(a, x]$ lies inside it where $a(n) = \omega_1$ and $a(k) = 0$ for $k \ne n$). Hence each $U_s$ is a countable intersection of open sets and is therefore open because $Y$ is a [P-space](p-space.md). The sets $U_s$ are pairwise disjoint and cover $Y$.

Every $U_s$ is nonempty: set $x(1) = \omega_1$, and for each $n \ge 2$ set $x(n) = \omega_1$ if $s(n) = 0$ and $x(n) = \omega_1(\omega_1 + 1)$ if $s(n) = 1$. Since $\omega_1(\omega_1 + 1) = \omega_1^2 + \omega_1$ has cofinality $\aleph_1$ and cardinality $\aleph_1 < \aleph_2$, we have $\omega_1 < \omega_1(\omega_1 + 1) < \omega_2 \le \omega_n$, so $x \in U_s$. Thus $\{U_s\}$ is a partition of $Y$ into $2^{\aleph_0}$ nonempty open sets, which has no countable subcover. $\blacksquare$
