---
value: false
status: lean
lean: TopologyByExample.BoxRealPower.not_firstCountable
---
## Proof

Suppose $(U_n)_{n \in \mathbb{N}}$ were a countable neighbourhood base at the zero sequence
$0 \in X$. Each $U_n$ contains a basic open box $\prod_{k \in \mathbb{N}} V_{n, k}$ about $0$.
Since $V_{n, n}$ is an open neighbourhood of $0$ in $\mathbb{R}$, choose a nonzero real
$t_n \in V_{n, n}$, and define $e^{(n)} \in X$ by $e^{(n)}(n) = t_n$ and $e^{(n)}(k) = 0$ for
$k \ne n$; then $e^{(n)} \in U_n$.

However, the open box $W = \prod_{n \in \mathbb{N}} (\mathbb{R} \setminus \{t_n\})$ is an open
neighbourhood of $0$ in $X$ containing no $e^{(n)}$ (as $e^{(n)}(n) = t_n$). Hence no $U_n$ is
contained in $W$, a contradiction. $\blacksquare$
