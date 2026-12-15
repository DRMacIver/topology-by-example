---
value: false
status: lean
lean: TopologyByExample.OmegaOneDoubledLimits.not_countablyMetacompactSpace
---
For each $n \in \mathbb{N}$, let $F_n = \{\lambda^{(k)} : \lambda \in \mathrm{Lim},\; k \ge n\}$. Each $F_n$ is closed (its complement contains $\omega_1$, and hence contains $(0, \lambda)$ for every doubled point $\lambda^{(k)} \in F_n^c$), the sequence $(F_n)$ is decreasing, and $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$.

Suppose $X$ is countably metacompact. By the [decreasing closed-sets criterion](../../theorems/countably-metacompact-decreasing-closed-sets.md), there exist open sets $G_n \supseteq F_n$ with $\bigcap_{n \in \mathbb{N}} G_n = \emptyset$. For each $n$ and each $\lambda \in \mathrm{Lim}$, we have $\lambda^{(n)} \in F_n \subseteq G_n$, so there is $f_n(\lambda) < \lambda$ with $(f_n(\lambda), \lambda) \subseteq G_n$.

We show that for each $n$, there is $\gamma_n < \omega_1$ such that $\{\lambda \in \mathrm{Lim} : f_n(\lambda) \le \gamma_n\}$ is unbounded in $\omega_1$. Otherwise, for each $\gamma < \omega_1$ there is $b(\gamma) < \omega_1$ bounding all $\lambda \in \mathrm{Lim}$ with $f_n(\lambda) \le \gamma$. Set $h(\gamma) = \max(\gamma, b(\gamma))$, define $c_0 = 0$ and $c_{j+1} = h(c_j) + 1$, and let $\lambda^* = \sup_{j \in \mathbb{N}} c_j$. Since $(c_j)$ is strictly increasing, $\lambda^* \in \mathrm{Lim}$. Then $f_n(\lambda^*) < \lambda^*$, so $f_n(\lambda^*) < c_j$ for some $j$, giving $\lambda^* \le b(c_j) \le h(c_j) < c_{j+1} \le \lambda^*$, a contradiction.

For each $n$ and every $\beta > \gamma_n$, choosing $\lambda > \beta$ in $\mathrm{Lim}$ with $f_n(\lambda) \le \gamma_n$ gives $\beta \in (f_n(\lambda), \lambda) \subseteq G_n$. Taking an upper bound $\gamma < \omega_1$ of $\{\gamma_n : n \in \mathbb{N}\}$, any ordinal $\beta > \gamma$ belongs to $\bigcap_{n \in \mathbb{N}} G_n$, contradicting $\bigcap_{n \in \mathbb{N}} G_n = \emptyset$. $\blacksquare$
