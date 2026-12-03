---
value: true
status: lean
lean: instance
---
## Proof

Fix a countable ordinal $\alpha < \omega_1$ and define $c_\alpha : L \to K$ by
$$
c_\alpha(\beta, x) = \begin{cases}
m & \text{if } \beta < \alpha, \\
x & \text{if } \beta = \alpha, \\
M & \text{if } \beta > \alpha.
\end{cases}
$$
Extend $c_\alpha$ to $L^*$ by setting $c_\alpha(\infty) = M$. Both $c_\alpha : L \to K$ and its extension to $L^*$ are continuous because the preimage of every subbasic open ray of $K$ is an open ray or empty: for $t \in K$, the preimage of $\{y \in K : y < t\}$ is empty if $t = m$, is $\{z : z < (\alpha, t)\}$ if $m < t < M$, and is $\{z : z < (\alpha + 1, m)\}$ if $t = M$; the preimage of $\{y \in K : y > t\}$ is empty if $t = M$ and is $\{z : z > (\alpha, t)\}$ if $t < M$.

If $p < q$ in $L$ (or in $L^*$), write $p = (\alpha, x)$ with $x \in B = K \setminus \{M\}$. Then $c_\alpha(p) = x$, while $c_\alpha(q)$ is either $y > x$ (if $q = (\alpha, y)$) or $M > x$ (if $q$ lies in a later block or $q = \infty$). In every case $c_\alpha(p) \ne c_\alpha(q)$. Thus a nonconstant path in either $L$ or $L^*$ would compose with some $c_\alpha$ to give a nonconstant path in $K$, contradicting that $K$ is [totally path disconnected](../lexicographic-hilbert-cube/totally-path-disconnected.md).

Consequently, both coordinate projections of any path in $L \times L^*$ are constant, so every path in $L \times L^*$ is constant. $\blacksquare$
